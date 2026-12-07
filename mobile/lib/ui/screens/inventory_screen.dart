import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oxwald_design/oxwald_design.dart' as design;

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ui/widgets/expiry_timeline.dart';
import 'package:oxwaldfood/ui/widgets/freeze_policy_dialog.dart';
import 'package:oxwaldfood/ui/widgets/product_avatar.dart';
import 'package:oxwaldfood/ui/widgets/product_detail_sheet.dart';

enum _StatusFilter { all, urgent, opened }

class InventoryScreen extends StatefulWidget {
  final FoodRepository repo;
  final VoidCallback? onOpenScanner;

  const InventoryScreen({super.key, required this.repo, this.onOpenScanner});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  StorageZoneType? _selectedZone; // null == Все
  _StatusFilter _statusFilter = _StatusFilter.all;

  @override
  Widget build(BuildContext context) {
    return OxwaldDesignScope(
      child: AnimatedBuilder(
        animation: widget.repo,
        builder: (context, _) {
          final now = DateTime.now();
          final allStacks = widget.repo.allStacks;

          final zoneStacks = _selectedZone == null
              ? allStacks
              : allStacks.where((s) => s.storageZone == _selectedZone).toList();

          final filteredStacks = zoneStacks.where((stack) {
            switch (_statusFilter) {
              case _StatusFilter.all:
                return true;
              case _StatusFilter.urgent:
                return stack.earliestExpiry.difference(now).inHours <= 48;
              case _StatusFilter.opened:
                return stack.hasAnyOpened;
            }
          }).toList();

          final urgentCount = zoneStacks
              .where((s) => s.earliestExpiry.difference(now).inHours <= 48)
              .length;
          final openedCount = zoneStacks.where((s) => s.hasAnyOpened).length;

          return RefreshIndicator(
            color: OxwaldColors.mintCyan,
            onRefresh: () => widget.repo.syncNow(),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              children: [
                // Zone Selector
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _ZonePill(
                        label: 'Все',
                        icon: Icons.apps_rounded,
                        count: allStacks.fold(0, (s, e) => s + e.totalCount),
                        selected: _selectedZone == null,
                        onTap: () => setState(() => _selectedZone = null),
                      ),
                      const SizedBox(width: 8),
                      _ZonePill(
                        label: 'Холодильник',
                        icon: Icons.kitchen_rounded,
                        count: allStacks
                            .where(
                              (s) => s.storageZone == StorageZoneType.fridge,
                            )
                            .fold(0, (s, e) => s + e.totalCount),
                        selected: _selectedZone == StorageZoneType.fridge,
                        onTap: () => setState(
                          () => _selectedZone = StorageZoneType.fridge,
                        ),
                      ),
                      const SizedBox(width: 8),
                      _ZonePill(
                        label: 'Морозилка',
                        icon: Icons.ac_unit_rounded,
                        count: allStacks
                            .where(
                              (s) => s.storageZone == StorageZoneType.freezer,
                            )
                            .fold(0, (s, e) => s + e.totalCount),
                        selected: _selectedZone == StorageZoneType.freezer,
                        onTap: () => setState(
                          () => _selectedZone = StorageZoneType.freezer,
                        ),
                      ),
                      const SizedBox(width: 8),
                      _ZonePill(
                        label: 'Полка',
                        icon: Icons.shelves,
                        count: allStacks
                            .where(
                              (s) => s.storageZone == StorageZoneType.pantry,
                            )
                            .fold(0, (s, e) => s + e.totalCount),
                        selected: _selectedZone == StorageZoneType.pantry,
                        onTap: () => setState(
                          () => _selectedZone = StorageZoneType.pantry,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Horizontal Expiry Timeline
                ExpiryTimeline(
                  stacks: zoneStacks,
                  onSelectStack: (stack) => showProductDetailSheet(
                    context: context,
                    repo: widget.repo,
                    initialStack: stack,
                  ),
                ),
                const SizedBox(height: 14),

                // Status Filters
                Row(
                  children: [
                    _FilterChip(
                      label: 'Все (${zoneStacks.length})',
                      selected: _statusFilter == _StatusFilter.all,
                      onTap: () =>
                          setState(() => _statusFilter = _StatusFilter.all),
                    ),
                    const SizedBox(width: 8),
                    _FilterChip(
                      label: 'Срочно ≤ 2д ($urgentCount)',
                      selected: _statusFilter == _StatusFilter.urgent,
                      accent: OxwaldColors.roseUrgent,
                      onTap: () =>
                          setState(() => _statusFilter = _StatusFilter.urgent),
                    ),
                    const SizedBox(width: 8),
                    _FilterChip(
                      label: 'Вскрытые ($openedCount)',
                      selected: _statusFilter == _StatusFilter.opened,
                      accent: OxwaldColors.amberWarning,
                      onTap: () =>
                          setState(() => _statusFilter = _StatusFilter.opened),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Product Stack List
                if (filteredStacks.isEmpty)
                  _EmptyInventoryPlaceholder(
                    hasFilters:
                        _selectedZone != null ||
                        _statusFilter != _StatusFilter.all,
                    onResetFilters: () => setState(() {
                      _selectedZone = null;
                      _statusFilter = _StatusFilter.all;
                    }),
                    onOpenScanner: widget.onOpenScanner,
                  )
                else
                  ...filteredStacks.map(
                    (stack) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _ProductStackCard(
                        stack: stack,
                        repo: widget.repo,
                        onTap: () => showProductDetailSheet(
                          context: context,
                          repo: widget.repo,
                          initialStack: stack,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ProductStackCard extends StatelessWidget {
  final ProductStack stack;
  final FoodRepository repo;
  final VoidCallback onTap;

  const _ProductStackCard({
    required this.stack,
    required this.repo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final now = clock.now();
    final remaining = stack.earliestExpiry.difference(now);
    final statusColor = OxwaldColors.expiryColor(
      remaining,
      isOpened: stack.hasAnyOpened,
    );
    final unitToOpen = stack.pickUnitToOpen();
    final unitToFreeze = stack.pickUnitToFreeze();
    final unitToComplete = stack.pickUnitToComplete();

    return design.OxwaldCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductAvatar(
                    imageUrl: stack.product.imageUrl,
                    iconKey: stack.product.iconKey,
                    size: 56,
                    countBadge: stack.totalCount,
                    hasChestnyZnak: stack.hasAnyChestnyZnak,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                stack.product.displayName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: OxwaldColors.textPrimary,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: statusColor.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: statusColor.withValues(alpha: 0.45),
                                ),
                              ),
                              child: Text(
                                OxwaldColors.formatRemainingRu(
                                  stack.earliestExpiry,
                                  now: now,
                                ),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: statusColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          [
                            stack.storageZone.titleRu,
                            if (stack.totalWeightGrams > 0)
                              '${stack.totalWeightGrams} г',
                            if (stack.openedCount > 0)
                              'Вскрыто: ${stack.openedCount}',
                            'до ${OxwaldColors.formatShortDateRu(stack.earliestExpiry)}',
                          ].join(' • '),
                          style: const TextStyle(
                            fontSize: 12,
                            color: OxwaldColors.textSecondary,
                          ),
                        ),
                        if (stack.nextExpiry != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              'След. упаковка: до ${OxwaldColors.formatShortDateRu(stack.nextExpiry!)}',
                              style: const TextStyle(
                                fontSize: 11,
                                color: OxwaldColors.textMuted,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  if (unitToOpen != null)
                    Expanded(
                      child: _QuickFefoButton(
                        label: '✂ Вскрыть (1)',
                        color: OxwaldColors.amberWarning,
                        onTap: () async {
                          await repo.openUnit(unitToOpen);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Вскрыта 1 уп. «${stack.product.title}» (срок пересчитан: ${unitToOpen.afterOpenHours} ч)',
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  if (unitToOpen != null &&
                      stack.storageZone != StorageZoneType.freezer)
                    const SizedBox(width: 8),
                  if (stack.storageZone != StorageZoneType.freezer &&
                      unitToFreeze != null)
                    Expanded(
                      child: _QuickFefoButton(
                        label: '❄ Мороз.',
                        color: OxwaldColors.electricBlue,
                        onTap: () => showFreezePolicyFlow(
                          context: context,
                          repo: repo,
                          unit: unitToFreeze,
                        ),
                      ),
                    ),
                  const SizedBox(width: 8),
                  if (unitToComplete != null)
                    Expanded(
                      child: _QuickFefoButton(
                        label: '✓ −1 Законч.',
                        color: OxwaldColors.mintCyan,
                        onTap: () async {
                          await repo.completeUnit(unitToComplete);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).clearSnackBars();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Завершено: «${stack.product.title}»',
                                ),
                                action: SnackBarAction(
                                  label: 'Отменить',
                                  textColor: OxwaldColors.mintCyan,
                                  onPressed: () =>
                                      repo.restoreUnit(unitToComplete),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickFefoButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickFefoButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _ZonePill extends StatelessWidget {
  final String label;
  final IconData icon;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  const _ZonePill({
    required this.label,
    required this.icon,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? OxwaldColors.primaryViolet : OxwaldColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected
                ? OxwaldColors.primaryVioletSoft
                : OxwaldColors.borderViolet,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? Colors.white : OxwaldColors.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : OxwaldColors.textPrimary,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white.withValues(alpha: 0.22)
                    : OxwaldColors.surfaceElevated,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: selected ? Colors.white : OxwaldColors.mintCyan,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    this.accent = OxwaldColors.electricBlue,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? accent.withValues(alpha: 0.22)
              : OxwaldColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? accent : OxwaldColors.borderViolet,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: selected ? accent : OxwaldColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _EmptyInventoryPlaceholder extends StatelessWidget {
  final bool hasFilters;
  final VoidCallback onResetFilters;
  final VoidCallback? onOpenScanner;

  const _EmptyInventoryPlaceholder({
    required this.hasFilters,
    required this.onResetFilters,
    this.onOpenScanner,
  });

  @override
  Widget build(BuildContext context) {
    return design.OxwaldCard(
      padding: const EdgeInsets.all(28),
      borderRadius: BorderRadius.circular(20),
      child: Column(
        children: [
          Icon(
            hasFilters ? Icons.filter_alt_off_rounded : Icons.kitchen_outlined,
            size: 46,
            color: OxwaldColors.primaryVioletSoft,
          ),
          const SizedBox(height: 12),
          Text(
            hasFilters
                ? 'По выбранным фильтрам ничего не найдено'
                : 'Запасов пока нет',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: OxwaldColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            hasFilters
                ? 'Попробуйте сбросить фильтры зоны или статуса.'
                : 'Отсканируйте продукты после магазина или добавьте овощи из раздела «Весовые».',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: OxwaldColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          if (hasFilters)
            OutlinedButton(
              onPressed: onResetFilters,
              child: const Text('Сбросить фильтры'),
            )
          else if (onOpenScanner != null)
            FilledButton.icon(
              onPressed: onOpenScanner,
              icon: const Icon(Icons.qr_code_scanner_rounded),
              label: const Text('Открыть сканер'),
            ),
        ],
      ),
    );
  }
}
