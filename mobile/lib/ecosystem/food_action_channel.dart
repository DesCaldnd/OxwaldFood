import 'package:flutter/services.dart';

import '../data/repository/food_repository.dart';
import 'food_quick_actions.dart';

/// Android entry point for `oxwald-food://action/...` intents.
final class FoodActionChannel {
  FoodActionChannel(this.repository)
    : _channel = const MethodChannel('ru.oxwald.food/actions');

  final FoodRepository repository;
  final MethodChannel _channel;
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    _channel.setMethodCallHandler(_handle);
    await _openInitial();
  }

  Future<void> _openInitial() async {
    final action = await _channel.invokeMethod<String>('getInitialAction');
    if (action != null) await _open(action);
  }

  Future<Object?> _handle(MethodCall call) async {
    if (call.method != 'openAction') throw MissingPluginException();
    final action = call.arguments;
    if (action is! String) {
      throw PlatformException(code: 'invalid_uri');
    }
    await _open(action);
    return null;
  }

  Future<void> _open(String action) async {
    try {
      final uri = Uri.parse(action);
      final result = await repository.handleActionUri(uri);
      // The native side needs acknowledgement only. Results remain available to
      // Dart callers, and scanner requests are delivered through scanRequests.
      assert(
        result.kind == FoodQuickActionKind.shoppingAdded ||
            result.kind == FoodQuickActionKind.scanRequested,
      );
    } on FoodActionException catch (error) {
      throw PlatformException(code: error.code);
    } on FormatException {
      throw PlatformException(code: 'invalid_uri');
    }
  }

  void dispose() {
    _channel.setMethodCallHandler(null);
  }
}
