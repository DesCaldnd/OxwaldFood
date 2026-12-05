import 'dart:async';

import 'package:grpc/grpc.dart';
import 'package:oxwald_auth/oxwald_auth.dart';
import 'package:oxwaldfood/data/food_data_scope.dart';
import 'package:oxwaldfood/ecosystem/food_account.dart';
import 'package:oxwaldfood/ecosystem/pass_food_auth.dart';

class MemorySecureStorage implements SecureStorage {
  final values = <String, String>{};

  @override
  Future<void> delete(String key) async => values.remove(key);

  @override
  Future<void> deleteAll() async => values.clear();

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async => values[key] = value;
}

class FakeFoodAccount extends FoodAccount {
  FakeFoodAccount({String? userId = 'test-user', bool online = true})
    : _fakeUserId = userId,
      _fakeOnline = online,
      _fakeScope = userId == null
          ? FoodDataScope.offline
          : FoodDataScope.personal(userId),
      super(storage: MemorySecureStorage());

  String? _fakeUserId;
  bool _fakeOnline;
  FoodDataScope _fakeScope;
  String? _fakeDisplayName;
  String? _fakeEmail;
  List<FoodFamily> _fakeFamilies = const [];
  bool _fakeBusy = false;
  bool _fakeNeedsTotp = false;
  bool lastQrOnly = false;
  String? _fakeError;
  FoodDeviceGrant? _fakeGrant;
  FoodPasskeyStage? _fakePasskeyStage;
  int refreshes = 0;
  int activeRefreshes = 0;
  int maxActiveRefreshes = 0;
  bool refreshRestoresOnline = false;
  bool refreshSucceeds = true;
  Completer<void>? refreshBarrier;
  Future<void>? _refreshing;
  int savedCredentialAttempts = 0;
  int cancels = 0;
  final passwordCalls = <(String, String, String?)>[];
  final passkeyIdentifiers = <String?>[];

  @override
  String? get userId => _fakeUserId;

  @override
  String? get deviceId => _fakeUserId == null ? null : 'test-device';

  @override
  String? get displayName => _fakeDisplayName;

  @override
  String? get email => _fakeEmail;

  @override
  bool get isAuthenticated => _fakeUserId != null;

  @override
  bool get isOnline => isAuthenticated && _fakeOnline;

  @override
  bool get restoring => false;

  @override
  bool get busy => _fakeBusy;

  @override
  bool get needsTotp => _fakeNeedsTotp;

  @override
  bool get canOfferSavedCredential => !isAuthenticated && !_fakeBusy;

  @override
  String? get error => _fakeError;

  @override
  FoodDeviceGrant? get grant => _fakeGrant;

  @override
  FoodPasskeyStage? get passkeyStage => _fakePasskeyStage;

  @override
  List<FoodFamily> get families => List.unmodifiable(_fakeFamilies);

  @override
  FoodDataScope get selectedScope =>
      _fakeUserId == null ? FoodDataScope.offline : _fakeScope;

  @override
  List<FoodDataScope> get availableScopes => [
    if (_fakeUserId case final id?) FoodDataScope.personal(id),
    for (final family in _fakeFamilies)
      if (_fakeUserId case final id?) FoodDataScope.family(id, family.id),
  ];

  @override
  FoodAccountProfile? get profile {
    final userId = _fakeUserId;
    if (userId == null) return null;
    return FoodAccountProfile(
      userId: userId,
      deviceId: 'test-device',
      email: _fakeEmail ?? '$userId@example.test',
      displayName: _fakeDisplayName,
      familyId: null,
      scopes: const {'openid', 'profile', 'email'},
      isOnline: isOnline,
    );
  }

  void setProfile({String? displayName, String? email}) {
    _fakeDisplayName = displayName;
    _fakeEmail = email;
    notifyListeners();
  }

  void setFamilies(List<FoodFamily> families) {
    _fakeFamilies = families;
    notifyListeners();
  }

  void requireTotp() {
    _fakeNeedsTotp = true;
    _fakeBusy = false;
    _fakeError = 'Введите код двухфакторной защиты';
    notifyListeners();
  }

  void showGrant(FoodDeviceGrant grant) {
    _fakeGrant = grant;
    _fakeBusy = true;
    notifyListeners();
  }

  void setPasskeyStage(FoodPasskeyStage? stage) {
    _fakePasskeyStage = stage;
    _fakeBusy = stage != null;
    notifyListeners();
  }

  @override
  Future<void> restore() async {}

  @override
  Future<void> tryAvailableCredential() async {
    savedCredentialAttempts++;
  }

  void setOnline(bool value) {
    _fakeOnline = value;
    notifyListeners();
  }

  void switchAccount(String userId) {
    _fakeUserId = userId;
    _fakeOnline = true;
    _fakeScope = FoodDataScope.personal(userId);
    notifyListeners();
  }

  @override
  Future<void> refresh() {
    final current = _refreshing;
    if (current != null) return current;
    final pending = _refresh();
    _refreshing = pending;
    return pending.whenComplete(() => _refreshing = null);
  }

  Future<void> _refresh() async {
    refreshes++;
    activeRefreshes++;
    if (activeRefreshes > maxActiveRefreshes) {
      maxActiveRefreshes = activeRefreshes;
    }
    try {
      final barrier = refreshBarrier;
      if (barrier != null) await barrier.future;
      if (refreshRestoresOnline) {
        _fakeOnline = refreshSucceeds;
        notifyListeners();
      }
    } finally {
      activeRefreshes--;
    }
  }

  @override
  Future<CallOptions> authenticatedOptions() async {
    if (!isOnline) throw StateError('offline');
    return CallOptions();
  }

  void _acceptFakeSignIn() {
    _fakeUserId ??= 'test-user';
    _fakeOnline = true;
    _fakeScope = FoodDataScope.personal(_fakeUserId!);
    _fakeBusy = false;
    _fakeNeedsTotp = false;
    _fakeGrant = null;
    _fakePasskeyStage = null;
    _fakeError = null;
    notifyListeners();
  }

  @override
  Future<void> signIn({bool qrOnly = false}) async {
    lastQrOnly = qrOnly;
    if (!qrOnly) _acceptFakeSignIn();
  }

  @override
  Future<void> signInWithPassword(
    String identifier,
    String password, {
    String? totp,
  }) async {
    passwordCalls.add((identifier, password, totp));
    if (_fakeNeedsTotp && totp != '123456') return;
    _acceptFakeSignIn();
  }

  @override
  Future<void> signInWithPasskey({
    String? identifier,
    bool immediatelyAvailable = false,
  }) async {
    passkeyIdentifiers.add(identifier);
    _acceptFakeSignIn();
  }

  @override
  void cancelSignIn() {
    cancels++;
    _fakeBusy = false;
    _fakeNeedsTotp = false;
    _fakeGrant = null;
    _fakePasskeyStage = null;
    notifyListeners();
  }

  @override
  Future<void> selectScope(FoodDataScope scope) async {
    if (!isAuthenticated || scope.accountId != _fakeUserId) {
      throw StateError('invalid scope');
    }
    _fakeScope = scope;
    notifyListeners();
  }

  @override
  Future<void> refreshFamilies() async {}

  @override
  Future<void> signOut() async {
    _fakeUserId = null;
    _fakeOnline = false;
    _fakeScope = FoodDataScope.offline;
    _fakeFamilies = const [];
    notifyListeners();
  }
}
