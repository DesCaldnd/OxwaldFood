import 'package:oxwaldfood/gen/oxwaldfood/v1/oxwaldfood.pb.dart' as pb;

enum FoodScopeType { user, family, offline }

/// Immutable account + data-scope identity used by transport and SQLite.
///
/// USER scope_id is the Pass user ID. FAMILY scope_id is a Pass family ID.
/// The offline scope quarantines pre-Pass data and is never sent by FoodRepository.
final class FoodDataScope {
  const FoodDataScope._({
    required this.accountId,
    required this.type,
    required this.scopeId,
  });

  factory FoodDataScope.personal(String userId) {
    _validateId(userId, 'userId');
    return FoodDataScope._(
      accountId: userId,
      type: FoodScopeType.user,
      scopeId: userId,
    );
  }

  factory FoodDataScope.family(String userId, String familyId) {
    _validateId(userId, 'userId');
    _validateId(familyId, 'familyId');
    return FoodDataScope._(
      accountId: userId,
      type: FoodScopeType.family,
      scopeId: familyId,
    );
  }

  static const offline = FoodDataScope._(
    accountId: 'offline',
    type: FoodScopeType.offline,
    scopeId: 'legacy',
  );

  final String accountId;
  final FoodScopeType type;
  final String scopeId;

  bool get isNetworkScoped => type != FoodScopeType.offline;

  pb.DataScope toProto() {
    if (!isNetworkScoped) {
      throw StateError('Offline data must not be sent to OxwaldFood');
    }
    return pb.DataScope(
      type: switch (type) {
        FoodScopeType.user => pb.DataScopeType.DATA_SCOPE_TYPE_USER,
        FoodScopeType.family => pb.DataScopeType.DATA_SCOPE_TYPE_FAMILY,
        FoodScopeType.offline => throw StateError('Unreachable'),
      },
      scopeId: scopeId,
    );
  }

  /// Scope metadata persisted inside every outbox payload for audit/restart safety.
  Map<String, Object?> toPayload() => {
    'account_id': accountId,
    'type': switch (type) {
      FoodScopeType.user => 'USER',
      FoodScopeType.family => 'FAMILY',
      FoodScopeType.offline => 'OFFLINE',
    },
    'scope_id': scopeId,
  };

  List<Object?> get key => [accountId, type.name, scopeId];

  static void _validateId(String value, String name) {
    if (value.isEmpty || value.length > 192 || value.contains('\u0000')) {
      throw ArgumentError.value(value, name, 'Invalid OxwaldPass identifier');
    }
  }

  @override
  bool operator ==(Object other) =>
      other is FoodDataScope &&
      other.accountId == accountId &&
      other.type == type &&
      other.scopeId == scopeId;

  @override
  int get hashCode => Object.hash(accountId, type, scopeId);

  @override
  String toString() => '$accountId/${type.name}/$scopeId';
}
