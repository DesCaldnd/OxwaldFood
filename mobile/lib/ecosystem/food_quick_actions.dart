import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:oxwald_intents/oxwald_intents.dart';
import 'package:oxwald_proto/oxwald_proto.dart' as proto;

import '../core/models/inventory_models.dart';
import '../data/food_data_scope.dart';

final class FoodScanRequest {
  const FoodScanRequest({required this.barcode, required this.scope});

  final String barcode;
  final FoodDataScope scope;
}

enum FoodQuickActionKind { shoppingAdded, scanRequested }

final class FoodQuickActionResult {
  const FoodQuickActionResult.shoppingAdded(ShoppingItemModel this.item)
    : kind = FoodQuickActionKind.shoppingAdded;
  const FoodQuickActionResult.scanRequested()
    : kind = FoodQuickActionKind.scanRequested,
      item = null;

  final FoodQuickActionKind kind;
  final ShoppingItemModel? item;
}

final class FoodActionException implements Exception {
  const FoodActionException(this.code);

  final String code;

  @override
  String toString() => 'FoodActionException: $code';
}

/// Incoming counterpart of oxwald_intents' `<scheme>://action/<id>?payload=...`.
///
/// Upstream fallback links are unsigned. If an HMAC key is configured, the
/// `signature` query parameter becomes mandatory and authenticates
/// `<action-id>\n<raw-base64url-payload>` using HMAC-SHA256. Without a key an
/// unsigned link is accepted for compatibility, but account/scope claims are
/// still ignored unless they exactly match the active Food context.
final class FoodQuickActions {
  FoodQuickActions({
    required bool Function() isAvailable,
    required FoodDataScope Function() currentScope,
    required bool Function(String listId) listExists,
    required Future<ShoppingItemModel> Function({
      required String listId,
      required String title,
      String quantityLabel,
    })
    addShoppingItem,
    required void Function(FoodScanRequest request) openScanner,
    String signingKey = '',
  }) : _isAvailable = isAvailable,
       _currentScope = currentScope,
       _listExists = listExists,
       _addShoppingItem = addShoppingItem,
       _openScanner = openScanner,
       _signingKey = signingKey,
       _manifests = ManifestCache(
         initialManifests: [
           proto.AppManifest(
             appId: 'oxwald.food',
             uriScheme: 'oxwald-food',
             supportedActions: [
               proto.ActionDescriptor(actionId: 'food.shopping.add'),
               proto.ActionDescriptor(actionId: 'food.scan_barcode'),
             ],
           ),
         ],
       );

  final bool Function() _isAvailable;
  final FoodDataScope Function() _currentScope;
  final bool Function(String) _listExists;
  final Future<ShoppingItemModel> Function({
    required String listId,
    required String title,
    String quantityLabel,
  })
  _addShoppingItem;
  final void Function(FoodScanRequest) _openScanner;
  final String _signingKey;
  final ManifestCache _manifests;

  Future<FoodQuickActionResult> handle(Uri uri) async {
    final actionId = _validateUri(uri);
    final payloadText = _singleQuery(uri, 'payload');
    if (payloadText == null || payloadText.isEmpty) {
      throw const FoodActionException('payload_required');
    }
    _validateSignature(actionId, payloadText, _singleQuery(uri, 'signature'));
    return _dispatch(actionId, _decodePayload(payloadText));
  }

  /// Executes a button received on an OxwaldPass notification.
  ///
  /// The server places the product title on [proto.Notification.title] and the
  /// remaining Food payload on the action button. Both the legacy flat scope
  /// fields and the canonical nested `{type,scope_id}` object are validated.
  Future<FoodQuickActionResult> handleNotification(
    proto.Notification notification,
    String buttonId,
  ) async {
    if (notification.appId != 'oxwald.food') {
      throw const FoodActionException('invalid_notification');
    }
    if (notification.userId.isNotEmpty &&
        notification.userId != _currentScope().accountId) {
      throw const FoodActionException('scope_mismatch');
    }
    proto.NotificationActionButton? button;
    for (final candidate in notification.actionButtons) {
      if (candidate.id == buttonId) {
        button = candidate;
        break;
      }
    }
    if (button == null || button.targetAppId != 'oxwald.food') {
      throw const FoodActionException('invalid_notification');
    }
    final actionId = _validateActionId(button.actionId);
    if (button.payloadJson.isEmpty ||
        utf8.encode(button.payloadJson).length > 8192) {
      throw const FoodActionException('invalid_payload');
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(button.payloadJson);
    } on Exception {
      throw const FoodActionException('invalid_payload');
    }
    if (decoded is! Map<String, Object?>) {
      throw const FoodActionException('invalid_payload');
    }
    final payload = Map<String, Object?>.of(decoded);
    final payloadTitle = payload['title'];
    if (payloadTitle == null ||
        (payloadTitle is String && payloadTitle.trim().isEmpty)) {
      payload['title'] = notification.title;
    }
    return _dispatch(actionId, payload);
  }

  Future<FoodQuickActionResult> _dispatch(
    String actionId,
    Map<String, Object?> payload,
  ) async {
    _validateContext(payload);
    switch (actionId) {
      case 'food.shopping.add':
        return _addShopping(payload);
      case 'food.scan_barcode':
        final barcode = _optionalString(payload, 'barcode', maxLength: 512);
        if (barcode != null && barcode.contains(RegExp(r'[\x00-\x1f]'))) {
          throw const FoodActionException('invalid_barcode');
        }
        _openScanner(
          FoodScanRequest(barcode: barcode ?? '', scope: _currentScope()),
        );
        return const FoodQuickActionResult.scanRequested();
      default:
        throw const FoodActionException('unsupported_action');
    }
  }

  String _validateUri(Uri uri) {
    if (uri.scheme != 'oxwald-food' ||
        uri.host != 'action' ||
        uri.userInfo.isNotEmpty ||
        uri.hasPort ||
        uri.hasFragment ||
        uri.pathSegments.length != 1) {
      throw const FoodActionException('invalid_uri');
    }
    return _validateActionId(uri.pathSegments.single);
  }

  String _validateActionId(String actionId) {
    final supported = _manifests
        .getById('oxwald.food')
        ?.supportedActions
        .any((action) => action.actionId == actionId);
    if (supported != true) {
      throw const FoodActionException('unsupported_action');
    }
    return actionId;
  }

  String? _singleQuery(Uri uri, String key) {
    final values = uri.queryParametersAll[key];
    if (values == null) return null;
    if (values.length != 1) throw FoodActionException('invalid_$key');
    return values.single;
  }

  Map<String, Object?> _decodePayload(String encoded) {
    if (encoded.length > 16384 ||
        !RegExp(r'^[A-Za-z0-9_-]+={0,2}$').hasMatch(encoded)) {
      throw const FoodActionException('invalid_payload');
    }
    try {
      final bytes = base64Url.decode(base64Url.normalize(encoded));
      if (bytes.length > 8192) throw const FormatException('payload too large');
      final decoded = jsonDecode(utf8.decode(bytes));
      if (decoded is! Map<String, Object?>) {
        throw const FormatException('payload must be an object');
      }
      return decoded;
    } on Exception {
      throw const FoodActionException('invalid_payload');
    }
  }

  void _validateSignature(String actionId, String payload, String? signature) {
    if (_signingKey.isEmpty) {
      if (signature != null) {
        throw const FoodActionException('signature_not_supported');
      }
      return;
    }
    if (signature == null ||
        !RegExp(r'^[A-Za-z0-9_-]+={0,2}$').hasMatch(signature)) {
      throw const FoodActionException('bad_signature');
    }
    try {
      final actual = base64Url.decode(base64Url.normalize(signature));
      final expected = Hmac(
        sha256,
        utf8.encode(_signingKey),
      ).convert(utf8.encode('$actionId\n$payload')).bytes;
      if (actual.length != expected.length) {
        throw const FoodActionException('bad_signature');
      }
      var difference = 0;
      for (var i = 0; i < actual.length; i++) {
        difference |= actual[i] ^ expected[i];
      }
      if (difference != 0) throw const FoodActionException('bad_signature');
    } on FoodActionException {
      rethrow;
    } on Exception {
      throw const FoodActionException('bad_signature');
    }
  }

  void _validateContext(Map<String, Object?> payload) {
    if (!_isAvailable()) throw const FoodActionException('unauthenticated');
    final scope = _currentScope();
    final accountId = _optionalString(payload, 'account_id', maxLength: 192);
    final scopeId = _optionalString(payload, 'scope_id', maxLength: 192);
    final scopeType = _optionalString(payload, 'scope_type', maxLength: 16);
    final familyId = _optionalString(payload, 'family_id', maxLength: 192);
    final nested = payload['scope'];
    String? nestedId;
    String? nestedType;
    if (nested != null) {
      if (nested is! Map<String, Object?>) {
        throw const FoodActionException('invalid_scope');
      }
      nestedId = _optionalString(nested, 'scope_id', maxLength: 192);
      nestedType = _optionalString(nested, 'type', maxLength: 16);
      if (nestedId == null || nestedType == null) {
        throw const FoodActionException('invalid_scope');
      }
      if ((scopeId != null && scopeId != nestedId) ||
          (scopeType != null && scopeType != nestedType)) {
        throw const FoodActionException('scope_mismatch');
      }
    }
    final expectedType = scope.toPayload()['type'];
    if ((accountId != null && accountId != scope.accountId) ||
        (scopeId != null && scopeId != scope.scopeId) ||
        (nestedId != null && nestedId != scope.scopeId) ||
        (scopeType != null && scopeType != expectedType) ||
        (nestedType != null && nestedType != expectedType) ||
        (familyId != null &&
            (scope.type != FoodScopeType.family ||
                familyId != scope.scopeId))) {
      throw const FoodActionException('scope_mismatch');
    }
  }

  Future<FoodQuickActionResult> _addShopping(
    Map<String, Object?> payload,
  ) async {
    final title = _optionalString(payload, 'title', maxLength: 200);
    if (title == null || title.isEmpty) {
      throw const FoodActionException('title_required');
    }
    final listId =
        _optionalString(payload, 'list_id', maxLength: 192) ??
        'default-weekly-list';
    if (!_listExists(listId)) throw const FoodActionException('list_not_found');
    final quantity =
        _optionalString(payload, 'quantity_label', maxLength: 80) ?? '';
    final item = await _addShoppingItem(
      listId: listId,
      title: title,
      quantityLabel: quantity,
    );
    _validateContext(payload);
    return FoodQuickActionResult.shoppingAdded(item);
  }

  String? _optionalString(
    Map<String, Object?> payload,
    String key, {
    required int maxLength,
  }) {
    final value = payload[key];
    if (value == null) return null;
    if (value is! String || value.length > maxLength) {
      throw FoodActionException('invalid_$key');
    }
    return value.trim();
  }
}
