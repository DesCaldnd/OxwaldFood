import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ui/screens/inventory_screen.dart';
import 'package:oxwaldfood/ui/screens/scanner_screen.dart';
import 'package:oxwaldfood/ui/screens/shopping_screen.dart';
import 'package:oxwaldfood/ui/screens/weighted_catalog_screen.dart';

class HomeShell extends StatefulWidget {
  final FoodRepository repo;

  const HomeShell({super.key, required this.repo});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tabIndex = 0;

  static const _titles = ['Запасы', 'Сканер', 'Весовые', 'Покупки'];

  Future<void> _openSettingsModal() async {
    widget.repo.refreshDevices();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => _SettingsDevicesSheet(repo: widget.repo),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.repo,
      builder: (context, _) {
        final isOnline = widget.repo.isOnline;
        final pending = widget.repo.pendingOpsCount;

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
                Text(_titles[_tabIndex]),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: isOnline
                        ? OxwaldColors.mintCyan.withValues(alpha: 0.16)
                        : OxwaldColors.amberWarning.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isOnline
                          ? OxwaldColors.mintCyan.withValues(alpha: 0.45)
                          : OxwaldColors.amberWarning.withValues(alpha: 0.45),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isOnline ? Icons.cloud_done_rounded : Icons.storage_rounded,
                        size: 12,
                        color: isOnline ? OxwaldColors.mintCyan : OxwaldColors.amberWarning,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isOnline
                            ? 'Синхр.'
                            : pending > 0
                                ? 'Оффлайн SQLite ($pending)'
                                : 'Оффлайн SQLite',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: isOnline ? OxwaldColors.mintCyan : OxwaldColors.amberWarning,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              if (!widget.repo.isOfflineMode)
                IconButton(
                  tooltip: 'Синхронизировать',
                  onPressed: widget.repo.isSyncing ? null : () => widget.repo.syncNow(),
                  icon: widget.repo.isSyncing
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
              IconButton(
                tooltip: 'Настройки и устройства',
                icon: const Icon(Icons.settings_rounded),
                onPressed: _openSettingsModal,
              ),
            ],
          ),
          body: IndexedStack(
            index: _tabIndex,
            children: [
              InventoryScreen(
                repo: widget.repo,
                onOpenScanner: () => setState(() => _tabIndex = 1),
              ),
              _tabIndex == 1
                  ? ScannerScreen(repo: widget.repo)
                  : const SizedBox.shrink(),
              WeightedCatalogScreen(repo: widget.repo),
              ShoppingScreen(repo: widget.repo),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _tabIndex,
            onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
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
            ],
          ),
        );
      },
    );
  }
}

class _SettingsDevicesSheet extends StatefulWidget {
  final FoodRepository repo;

  const _SettingsDevicesSheet({required this.repo});

  @override
  State<_SettingsDevicesSheet> createState() => _SettingsDevicesSheetState();
}

class _SettingsDevicesSheetState extends State<_SettingsDevicesSheet> {
  String? _pairingCode;
  DateTime? _pairingExpiresAt;
  bool _pairingBusy = false;
  String? _pairingError;

  Future<void> _generatePairingQr() async {
    setState(() {
      _pairingBusy = true;
      _pairingError = null;
    });
    try {
      final res = await widget.repo.createPairingCode();
      setState(() {
        _pairingCode = res.pairingCode;
        _pairingExpiresAt =
            DateTime.fromMillisecondsSinceEpoch(res.expiresAtUnix.toInt() * 1000);
      });
    } catch (e) {
      setState(() => _pairingError = 'Требуется подключение к серверу: $e');
    } finally {
      if (mounted) setState(() => _pairingBusy = false);
    }
  }

  Future<void> _pickDailyReminderTime() async {
    final parts = widget.repo.dailyReminderTime.split(':');
    final h = parts.length == 2 ? (int.tryParse(parts[0]) ?? 19) : 19;
    final m = parts.length == 2 ? (int.tryParse(parts[1]) ?? 0) : 0;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: h, minute: m),
    );
    if (picked != null) {
      final hhmm =
          '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      await widget.repo.setDailyReminderTime(hhmm);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.repo,
      builder: (context, _) {
        final qrPayload = _pairingCode != null
            ? 'oxwaldfood://pair?code=$_pairingCode&host=${widget.repo.grpc.host}'
            : null;

        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.8,
          maxChildSize: 0.94,
          builder: (ctx, scrollController) => ListView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: OxwaldColors.textMuted.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Настройки и устройства',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 14),

              // Server status card
              Card(
                child: ListTile(
                  leading: Icon(
                    widget.repo.isOnline ? Icons.cloud_done_rounded : Icons.cloud_off_rounded,
                    color: widget.repo.isOnline
                        ? OxwaldColors.mintCyan
                        : OxwaldColors.amberWarning,
                  ),
                  title: Text('${widget.repo.grpc.host}:${widget.repo.grpc.port}'),
                  subtitle: Text(
                    widget.repo.isOfflineMode
                        ? 'Локальный оффлайн-режим (SQLite)'
                        : widget.repo.isOnline
                            ? 'Подключено • в очереди: ${widget.repo.pendingOpsCount}'
                            : 'Нет связи • оффлайн-очередь: ${widget.repo.pendingOpsCount}',
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Daily notification time
              Card(
                child: ListTile(
                  leading: const Icon(Icons.notifications_rounded,
                      color: OxwaldColors.electricBlue),
                  title: const Text('Ежедневная сводка сроков'),
                  subtitle: Text('Напоминание каждый день в ${widget.repo.dailyReminderTime}'),
                  trailing: TextButton(
                    onPressed: _pickDailyReminderTime,
                    child: const Text('Изменить'),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Pair another device QR generator
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Подключить ещё устройство',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Отсканируйте QR-код на втором телефоне или планшете — он подключится к вашему аккаунту без ввода пароля.',
                        style: TextStyle(fontSize: 12, color: OxwaldColors.textSecondary),
                      ),
                      const SizedBox(height: 12),
                      if (qrPayload != null) ...[
                        Center(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: QrImageView(
                              data: qrPayload,
                              size: 190,
                              backgroundColor: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SelectableText(
                              _pairingCode!,
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: OxwaldColors.mintCyan,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.copy_rounded, size: 18),
                              onPressed: () {
                                Clipboard.setData(ClipboardData(text: _pairingCode!));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Код скопирован')),
                                );
                              },
                            ),
                          ],
                        ),
                        if (_pairingExpiresAt != null)
                          Text(
                            'Действителен до ${_pairingExpiresAt!.hour.toString().padLeft(2, '0')}:${_pairingExpiresAt!.minute.toString().padLeft(2, '0')}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 11, color: OxwaldColors.textMuted),
                          ),
                        const SizedBox(height: 8),
                      ],
                      if (_pairingError != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            _pairingError!,
                            style: const TextStyle(fontSize: 12, color: OxwaldColors.roseUrgent),
                          ),
                        ),
                      FilledButton.icon(
                        onPressed: _pairingBusy ? null : _generatePairingQr,
                        icon: const Icon(Icons.qr_code_2_rounded),
                        label: Text(
                          qrPayload == null ? 'Показать QR для привязки' : 'Обновить QR-код',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Active devices list
              if (widget.repo.devices.isNotEmpty) ...[
                const Text(
                  'Активные устройства',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                ...widget.repo.devices.map(
                  (d) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        leading: Icon(
                          Icons.smartphone_rounded,
                          color: d.isCurrent
                              ? OxwaldColors.mintCyan
                              : OxwaldColors.textSecondary,
                        ),
                        title: Text(d.isCurrent ? '${d.name} (это устройство)' : d.name),
                        subtitle: Text(
                          'Активность: ${OxwaldColors.formatShortDateRu(d.lastSeenAt)}',
                          style: const TextStyle(fontSize: 12),
                        ),
                        trailing: d.isCurrent
                            ? null
                            : TextButton(
                                style: TextButton.styleFrom(
                                  foregroundColor: OxwaldColors.roseUrgent,
                                ),
                                onPressed: () => widget.repo.revokeDevice(d.id),
                                child: const Text('Отозвать'),
                              ),
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 16),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: OxwaldColors.roseUrgent,
                  side: BorderSide(color: OxwaldColors.roseUrgent.withValues(alpha: 0.5)),
                ),
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  await widget.repo.logout();
                },
                icon: const Icon(Icons.logout_rounded),
                label: Text(
                  widget.repo.isOfflineMode ? 'Перейти ко входу на сервер' : 'Выйти из аккаунта',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
