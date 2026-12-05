import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart' as flutter;
import 'package:material_ui/material_ui.dart';
import 'package:oxwald_design/oxwald_design.dart' as design;

import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/food_data_scope.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ecosystem/food_account.dart';
import 'package:oxwaldfood/ecosystem/food_quick_actions.dart';
import 'package:oxwaldfood/ecosystem/food_updates.dart';
import 'package:oxwaldfood/ui/screens/inventory_screen.dart';
import 'package:oxwaldfood/ui/screens/scanner_screen.dart';
import 'package:oxwaldfood/ui/screens/shopping_screen.dart';
import 'package:oxwaldfood/ui/screens/weighted_catalog_screen.dart';

class HomeShell extends StatefulWidget {
  final FoodRepository repo;
  final ScannerCameraBuilder? scannerCameraBuilder;

  const HomeShell({super.key, required this.repo, this.scannerCameraBuilder});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> with WidgetsBindingObserver {
  int _tabIndex = 0;
  StreamSubscription<FoodScanRequest>? _scanRequestsSubscription;
  FoodScanRequest? _pendingScanRequest;
  FoodScanRequest? _activeScanRequest;
  bool _scanNavigationScheduled = false;
  bool _foreground = true;
  DateTime? _lastUpdateCheck;

  static const _titles = ['Запасы', 'Сканер', 'Весовые', 'Покупки', 'Аккаунт'];
  static const _updateCheckInterval = Duration(hours: 2);

  @override
  void initState() {
    super.initState();
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    _foreground = lifecycle == null || lifecycle == AppLifecycleState.resumed;
    WidgetsBinding.instance.addObserver(this);
    widget.repo.addListener(_checkForUpdate);
    _subscribeToScanRequests();
    unawaited(_checkForUpdate());
    final pending = widget.repo.takePendingScanRequest();
    if (pending != null) _queueScanRequest(widget.repo, pending);
  }

  @override
  void didUpdateWidget(covariant HomeShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (identical(oldWidget.repo, widget.repo)) return;
    oldWidget.repo.removeListener(_checkForUpdate);
    widget.repo.addListener(_checkForUpdate);
    _lastUpdateCheck = null;
    unawaited(_scanRequestsSubscription?.cancel());
    _pendingScanRequest = null;
    _activeScanRequest = null;
    _subscribeToScanRequests();
    unawaited(_checkForUpdate());
    final pending = widget.repo.takePendingScanRequest();
    if (pending != null) _queueScanRequest(widget.repo, pending);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    if (_foreground) unawaited(_checkForUpdate());
  }

  Future<void> _checkForUpdate() async {
    if (!mounted || !_foreground) return;
    final repo = widget.repo;
    final updates = repo.updates;
    final lastCheck = _lastUpdateCheck;
    if (!repo.isAuthenticated ||
        !repo.isOnline ||
        repo.isOfflineMode ||
        updates.state.checking ||
        (lastCheck != null &&
            DateTime.now().difference(lastCheck) < _updateCheckInterval)) {
      return;
    }
    _lastUpdateCheck = DateTime.now();
    await updates.check();
  }

  void _subscribeToScanRequests() {
    final repo = widget.repo;
    _scanRequestsSubscription = repo.scanRequests.listen(
      (request) => _queueScanRequest(repo, request),
    );
  }

  void _queueScanRequest(FoodRepository repo, FoodScanRequest request) {
    if (!mounted ||
        !identical(repo, widget.repo) ||
        identical(request, _activeScanRequest)) {
      return;
    }
    _pendingScanRequest = request;
    if (_scanNavigationScheduled) return;
    _scanNavigationScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scanNavigationScheduled = false;
      if (!mounted) return;
      final pending = _pendingScanRequest;
      _pendingScanRequest = null;
      if (pending == null ||
          pending.scope != widget.repo.selectedScope ||
          identical(pending, _activeScanRequest)) {
        return;
      }
      setState(() {
        _activeScanRequest = pending;
        _tabIndex = 1;
      });
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.repo.removeListener(_checkForUpdate);
    unawaited(_scanRequestsSubscription?.cancel());
    super.dispose();
  }

  List<design.OxwaldContextItem> _contextItems(FoodAccount account) => [
    design.OxwaldContextItem(
      id: 'personal:${account.userId}',
      name: account.displayName?.trim().isNotEmpty == true
          ? 'Личное · ${account.displayName}'
          : 'Личное пространство',
      kind: design.OxwaldContextKind.personal,
      subtitle: account.email,
    ),
    for (final family in account.families)
      design.OxwaldContextItem(
        id: 'family:${family.id}',
        name: family.name,
        kind: design.OxwaldContextKind.family,
        subtitle: 'Семейные запасы',
      ),
  ];

  Future<void> _selectContext(design.OxwaldContextItem item) async {
    final userId = widget.repo.account.userId;
    if (userId == null) return;
    final scope = item.kind == design.OxwaldContextKind.family
        ? FoodDataScope.family(userId, item.id.substring('family:'.length))
        : FoodDataScope.personal(userId);
    await widget.repo.selectScope(scope);
  }

  @override
  Widget build(BuildContext context) {
    return OxwaldDesignScope(
      child: AnimatedBuilder(
        animation: widget.repo,
        builder: (context, _) {
          final repo = widget.repo;
          final isOnline = repo.isOnline;
          final pending = repo.pendingOpsCount;
          final account = repo.account;
          final contexts = _contextItems(account);
          final hasFamilies = account.families.isNotEmpty;

          return Scaffold(
            appBar: AppBar(
              title: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/icon/oxwaldfood_logo.png',
                      width: 28,
                      height: 28,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(_titles[_tabIndex])),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: isOnline
                            ? OxwaldColors.mintCyan.withValues(alpha: 0.16)
                            : OxwaldColors.amberWarning.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isOnline
                              ? OxwaldColors.mintCyan.withValues(alpha: 0.45)
                              : OxwaldColors.amberWarning.withValues(
                                  alpha: 0.45,
                                ),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isOnline
                                ? Icons.cloud_done_rounded
                                : Icons.storage_rounded,
                            size: 12,
                            color: isOnline
                                ? OxwaldColors.mintCyan
                                : OxwaldColors.amberWarning,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              isOnline
                                  ? 'Синхр.'
                                  : pending > 0
                                  ? 'Оффлайн SQLite ($pending)'
                                  : 'Оффлайн SQLite',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: isOnline
                                    ? OxwaldColors.mintCyan
                                    : OxwaldColors.amberWarning,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                if (!repo.isOfflineMode)
                  IconButton(
                    tooltip: 'Синхронизировать',
                    onPressed: repo.isSyncing ? null : () => repo.syncNow(),
                    icon: repo.isSyncing
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: OxwaldColors.mintCyan,
                            ),
                          )
                        : const Icon(Icons.sync_rounded),
                  ),
              ],
              bottom: hasFamilies
                  ? PreferredSize(
                      preferredSize: const Size.fromHeight(48),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                          child: flutter.Localizations(
                            locale: const Locale('ru'),
                            delegates: const [
                              flutter.DefaultMaterialLocalizations.delegate,
                              flutter.DefaultWidgetsLocalizations.delegate,
                            ],
                            child: design.OxwaldContextSwitcher(
                              key: const Key('food-context-switcher'),
                              items: contexts,
                              selectedId: switch (repo.selectedScope.type) {
                                FoodScopeType.family =>
                                  'family:${repo.selectedScope.scopeId}',
                                _ => 'personal:${account.userId}',
                              },
                              onSelected: (item) =>
                                  unawaited(_selectContext(item)),
                              compact: true,
                              modalTitle: 'Личный или семейный контекст',
                            ),
                          ),
                        ),
                      ),
                    )
                  : null,
            ),
            body: IndexedStack(
              index: _tabIndex,
              children: [
                InventoryScreen(
                  repo: repo,
                  onOpenScanner: () => setState(() {
                    _activeScanRequest = null;
                    _tabIndex = 1;
                  }),
                ),
                _tabIndex == 1
                    ? ScannerScreen(
                        repo: repo,
                        scanRequest: _activeScanRequest,
                        cameraBuilder: widget.scannerCameraBuilder,
                      )
                    : const SizedBox.shrink(),
                WeightedCatalogScreen(repo: repo),
                ShoppingScreen(repo: repo),
                _AccountTab(repo: repo),
              ],
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _tabIndex,
              onDestinationSelected: (idx) => setState(() {
                if (idx != 1) _activeScanRequest = null;
                _tabIndex = idx;
              }),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.kitchen_outlined),
                  selectedIcon: Icon(Icons.kitchen_rounded),
                  label: 'Запасы',
                ),
                NavigationDestination(
                  icon: Icon(Icons.qr_code_scanner_outlined),
                  selectedIcon: Icon(Icons.qr_code_scanner_rounded),
                  label: 'Сканер',
                ),
                NavigationDestination(
                  icon: Icon(Icons.scale_outlined),
                  selectedIcon: Icon(Icons.scale_rounded),
                  label: 'Весовые',
                ),
                NavigationDestination(
                  icon: Icon(Icons.shopping_cart_outlined),
                  selectedIcon: Icon(Icons.shopping_cart_rounded),
                  label: 'Покупки',
                ),
                NavigationDestination(
                  icon: Icon(Icons.account_circle_outlined),
                  selectedIcon: Icon(Icons.account_circle_rounded),
                  label: 'Аккаунт',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _AccountTab extends StatelessWidget {
  const _AccountTab({required this.repo});

  final FoodRepository repo;

  Future<void> _pickDailyReminderTime(BuildContext context) async {
    final parts = repo.dailyReminderTime.split(':');
    final h = parts.length == 2 ? (int.tryParse(parts[0]) ?? 19) : 19;
    final m = parts.length == 2 ? (int.tryParse(parts[1]) ?? 0) : 0;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: h, minute: m),
    );
    if (picked != null) {
      final hhmm =
          '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      await repo.setDailyReminderTime(hhmm);
    }
  }

  Future<void> _installUpdate(BuildContext context) async {
    try {
      final result = await repo.updates.install();
      if (context.mounted && result == FoodInstallResult.permissionRequired) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Разрешите установку из этого источника и нажмите «Обновить» ещё раз',
            ),
          ),
        );
      }
    } on Exception {
      // FoodUpdates exposes the localized error in its state.
    }
  }

  @override
  Widget build(BuildContext context) {
    final account = repo.account;
    final profile = account.profile;
    final update = repo.updates.state;
    final shoppingItems = repo.shoppingLists.fold<int>(
      0,
      (count, list) => count + list.items.length,
    );
    return ListView(
      key: const Key('account-scroll-view'),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        if (update.available || update.error != null) ...[
          design.OxwaldUpdateBanner(
            key: const Key('food-update-banner'),
            version: update.version,
            message:
                update.error ??
                (update.downloading
                    ? 'Обновляем OxwaldFood до ${update.version}…'
                    : 'Доступно обновление OxwaldFood ${update.version}'),
            actionLabel: update.downloading
                ? 'Обновление…'
                : update.available
                ? 'Обновить'
                : 'Повторить',
            isUpdating: update.downloading,
            onUpdate: update.downloading
                ? null
                : update.available
                ? () => unawaited(_installUpdate(context))
                : () => unawaited(repo.updates.check()),
            onDismiss: update.downloading ? null : repo.updates.dismiss,
          ),
          const SizedBox(height: 12),
        ],
        design.OxwaldCard(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: OxwaldColors.primaryViolet.withValues(
                  alpha: 0.25,
                ),
                child: const Icon(
                  Icons.person_rounded,
                  size: 30,
                  color: OxwaldColors.mintCyan,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile?.displayName?.trim().isNotEmpty == true
                          ? profile!.displayName!
                          : repo.isOfflineMode
                          ? 'Локальный режим'
                          : 'Аккаунт OxwaldPass',
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      profile?.email ?? 'Данные хранятся только на устройстве',
                      style: const TextStyle(
                        fontSize: 12,
                        color: OxwaldColors.textSecondary,
                      ),
                    ),
                    if (profile != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        profile.isOnline
                            ? 'Подключено к OxwaldPass'
                            : 'Оффлайн',
                        style: TextStyle(
                          fontSize: 11,
                          color: profile.isOnline
                              ? OxwaldColors.mintCyan
                              : OxwaldColors.amberWarning,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        design.OxwaldGroupedList(
          header: 'Данные в текущем контексте',
          children: [
            design.OxwaldStatRow(
              label: 'Группы продуктов',
              value: '${repo.allStacks.length}',
              leading: const Icon(Icons.kitchen_rounded),
            ),
            design.OxwaldStatRow(
              label: 'Упаковки',
              value: '${repo.units.length}',
              leading: const Icon(Icons.inventory_2_rounded),
            ),
            design.OxwaldStatRow(
              label: 'Списки покупок',
              value: '${repo.shoppingLists.length}',
              leading: const Icon(Icons.shopping_cart_rounded),
            ),
            design.OxwaldStatRow(
              label: 'Позиции в покупках',
              value: '$shoppingItems',
              leading: const Icon(Icons.checklist_rounded),
            ),
          ],
        ),
        const SizedBox(height: 12),
        design.OxwaldGroupedList(
          header: 'Семейные контексты',
          children: [
            if (repo.isOfflineMode)
              const design.OxwaldListTile(
                title: 'Доступно после входа в OxwaldPass',
                leading: Icon(Icons.cloud_off_rounded),
              )
            else if (account.families.isEmpty)
              design.OxwaldListTile(
                title: 'Нет доступных семей',
                subtitle: 'Личные и семейные данные хранятся раздельно',
                leading: const Icon(Icons.family_restroom_rounded),
                trailing: IconButton(
                  tooltip: 'Обновить список семей',
                  onPressed: () => repo.refreshFamilies(),
                  icon: const Icon(Icons.refresh_rounded),
                ),
              )
            else
              for (final family in account.families)
                design.OxwaldListTile(
                  title: family.name,
                  subtitle:
                      repo.selectedScope.type == FoodScopeType.family &&
                          repo.selectedScope.scopeId == family.id
                      ? 'Выбрано · семейные данные'
                      : 'Семейные данные',
                  leading: const Icon(Icons.family_restroom_rounded),
                  showChevron: true,
                  onTap: () {
                    final userId = account.userId;
                    if (userId != null) {
                      unawaited(
                        repo.selectScope(
                          FoodDataScope.family(userId, family.id),
                        ),
                      );
                    }
                  },
                ),
          ],
        ),
        const SizedBox(height: 12),
        design.OxwaldGroupedList(
          header: 'Уведомления',
          children: [
            ListTile(
              leading: const Icon(
                Icons.notifications_rounded,
                color: OxwaldColors.electricBlue,
              ),
              title: const Text('Ежедневная сводка сроков'),
              subtitle: Text('Каждый день в ${repo.dailyReminderTime}'),
              trailing: TextButton(
                onPressed: () => _pickDailyReminderTime(context),
                child: const Text('Изменить'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        design.OxwaldButton(
          key: const Key('account-logout-button'),
          label: repo.isOfflineMode
              ? 'Перейти ко входу в OxwaldPass'
              : 'Выйти из аккаунта',
          icon: Icons.logout_rounded,
          variant: design.OxwaldButtonVariant.dangerOutline,
          expand: true,
          onPressed: () => unawaited(repo.logout()),
        ),
      ],
    );
  }
}
