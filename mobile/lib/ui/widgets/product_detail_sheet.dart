import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oxwald_design/oxwald_design.dart' as design;

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ui/product_title_validation.dart';
import 'package:oxwaldfood/ui/widgets/freeze_policy_dialog.dart';
import 'package:oxwaldfood/ui/widgets/product_avatar.dart';

Future<void> showProductDetailSheet({
  required BuildContext context,
  required FoodRepository repo,
  required ProductStack initialStack,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) {
      var selectedZone = initialStack.storageZone;
      return StatefulBuilder(
        builder: (ctx, setSheetState) => OxwaldDesignScope(
          child: _ProductDetailSheetBody(
            repo: repo,
            productId: initialStack.productId,
            storageZone: selectedZone,
            fallbackStack: initialStack,
            onZoneChanged: (zone) => setSheetState(() => selectedZone = zone),
          ),
        ),
      );
    },
  );
}

Future<void> _showRenameProductDialog(
  BuildContext context,
  FoodRepository repo,
  CatalogProductModel product,
) async {
  final titleController = TextEditingController(text: product.title);
  String? titleError;

  await showDialog<void>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (dialogContext, setDialogState) => AlertDialog(
        title: const Text('Название продукта'),
        content: TextField(
          key: const Key('rename-product-title-field'),
          controller: titleController,
          autofocus: true,
          onChanged: (_) {
            if (titleError != null) {
              setDialogState(() => titleError = null);
            }
          },
          decoration: InputDecoration(
            labelText: 'Название',
            errorText: titleError,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Отмена'),
          ),
          FilledButton(
            key: const Key('rename-product-save'),
            onPressed: () async {
              final title = titleController.text.trim();
              if (!isValidProductTitle(title)) {
                setDialogState(() {
                  titleError = 'Введите название, а не только цифры';
                });
                return;
              }
              await repo.renameProduct(productId: product.id, title: title);
              if (dialogContext.mounted) {
                Navigator.of(dialogContext).pop();
              }
            },
            child: const Text('Сохранить'),
          ),
        ],
      ),
    ),
  );
}

class _ProductDetailSheetBody extends StatelessWidget {
  final FoodRepository repo;
  final String productId;
  final StorageZoneType storageZone;
  final ProductStack fallbackStack;
  final ValueChanged<StorageZoneType> onZoneChanged;

  const _ProductDetailSheetBody({
    required this.repo,
    required this.productId,
    required this.storageZone,
    required this.fallbackStack,
    required this.onZoneChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: repo,
      builder: (context, _) {
        final liveStack = repo.allStacks
            .where(
              (s) => s.productId == productId && s.storageZone == storageZone,
            )
            .firstOrNull;

        if (liveStack == null) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.check_circle_outline_rounded,
                  color: OxwaldColors.mintCyan,
                  size: 42,
                ),
                const SizedBox(height: 10),
                Text(
                  'Все единицы «${fallbackStack.product.title}» в этой зоне завершены',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Закрыть'),
                ),
              ],
            ),
          );
        }

        final prod = liveStack.product;
        final hasNutrition =
            prod.kcal100g > 0 ||
            prod.proteins100g > 0 ||
            prod.fats100g > 0 ||
            prod.carbs100g > 0;

        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.78,
          minChildSize: 0.45,
          maxChildSize: 0.94,
          builder: (context, scrollController) => ListView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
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
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductAvatar(
                    imageUrl: prod.imageUrl,
                    iconKey: prod.iconKey,
                    size: 72,
                    countBadge: liveStack.totalCount,
                    hasChestnyZnak: liveStack.hasAnyChestnyZnak,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                prod.displayName,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                  color: OxwaldColors.textPrimary,
                                ),
                              ),
                            ),
                            IconButton(
                              key: const Key('edit-product-title'),
                              tooltip: 'Редактировать название',
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(
                                Icons.edit_rounded,
                                size: 20,
                                color: OxwaldColors.textSecondary,
                              ),
                              onPressed: () =>
                                  _showRenameProductDialog(context, repo, prod),
                            ),
                          ],
                        ),
                        if (prod.brand.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(
                              prod.brand,
                              style: const TextStyle(
                                fontSize: 13,
                                color: OxwaldColors.textSecondary,
                              ),
                            ),
                          ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            _InfoPill(
                              label: liveStack.storageZone.titleRu,
                              color: OxwaldColors.electricBlue,
                            ),
                            if (prod.categoryTitleRu.isNotEmpty)
                              _InfoPill(
                                label: prod.categoryTitleRu,
                                color: OxwaldColors.primaryViolet,
                              ),
                            if (prod.nutriscore.isNotEmpty)
                              _InfoPill(
                                label:
                                    'Nutri-Score ${prod.nutriscore.toUpperCase()}',
                                color: _nutriColor(prod.nutriscore),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (hasNutrition) ...[
                design.OxwaldCard(
                  variant: design.OxwaldCardVariant.inset,
                  padding: const EdgeInsets.all(14),
                  borderRadius: BorderRadius.circular(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Пищевая ценность на 100 г',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: OxwaldColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _NutrientCell(
                            label: 'Ккал',
                            value: prod.kcal100g.toStringAsFixed(0),
                            color: OxwaldColors.mintCyan,
                          ),
                          _NutrientCell(
                            label: 'Белки',
                            value: '${prod.proteins100g.toStringAsFixed(1)} г',
                            color: OxwaldColors.electricBlue,
                          ),
                          _NutrientCell(
                            label: 'Жиры',
                            value: '${prod.fats100g.toStringAsFixed(1)} г',
                            color: OxwaldColors.amberWarning,
                          ),
                          _NutrientCell(
                            label: 'Углеводы',
                            value: '${prod.carbs100g.toStringAsFixed(1)} г',
                            color: OxwaldColors.primaryVioletSoft,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
              // Freeze policy info
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: OxwaldColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(
                      prod.freezePolicy == FreezePolicyType.forbidden
                          ? Icons.block_rounded
                          : prod.freezePolicy == FreezePolicyType.warnQuality
                          ? Icons.ac_unit_rounded
                          : Icons.ac_unit_rounded,
                      size: 18,
                      color: prod.freezePolicy == FreezePolicyType.forbidden
                          ? OxwaldColors.roseUrgent
                          : prod.freezePolicy == FreezePolicyType.warnQuality
                          ? OxwaldColors.amberWarning
                          : OxwaldColors.mintCyan,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Заморозка: ${prod.freezePolicy.titleRu}'
                        '${prod.freezeNoteRu.isNotEmpty ? ' — ${prod.freezeNoteRu}' : ''}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: OxwaldColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Упаковки в группе (${liveStack.totalCount})',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: OxwaldColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              ...liveStack.units.asMap().entries.map((entry) {
                final idx = entry.key;
                final unit = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _UnitTile(
                    index: idx + 1,
                    unit: unit,
                    repo: repo,
                    onMoved: onZoneChanged,
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Color _nutriColor(String score) {
    switch (score.toUpperCase()) {
      case 'A':
      case 'B':
        return OxwaldColors.mintCyan;
      case 'C':
        return OxwaldColors.amberWarning;
      case 'D':
      case 'E':
        return OxwaldColors.roseUrgent;
      default:
        return OxwaldColors.textSecondary;
    }
  }
}

class _UnitTile extends StatelessWidget {
  final int index;
  final InventoryUnitModel unit;
  final FoodRepository repo;
  final ValueChanged<StorageZoneType> onMoved;

  const _UnitTile({
    required this.index,
    required this.unit,
    required this.repo,
    required this.onMoved,
  });

  Future<void> _moveTo(BuildContext context, StorageZoneType target) async {
    if (target == StorageZoneType.freezer) {
      final moved = await showFreezePolicyFlow(
        context: context,
        repo: repo,
        unit: unit,
      );
      if (moved) onMoved(target);
      return;
    }
    await repo.moveUnitToZone(unit, target);
    onMoved(target);
  }

  IconData _zoneIcon(StorageZoneType zone) {
    switch (zone) {
      case StorageZoneType.fridge:
        return Icons.kitchen_rounded;
      case StorageZoneType.pantry:
        return Icons.shelves;
      case StorageZoneType.freezer:
        return Icons.ac_unit_rounded;
    }
  }

  String _moveLabel(StorageZoneType zone) {
    switch (zone) {
      case StorageZoneType.fridge:
        return 'В холодильник';
      case StorageZoneType.pantry:
        return 'На полку';
      case StorageZoneType.freezer:
        return 'Морозилка';
    }
  }

  @override
  Widget build(BuildContext context) {
    final now = clock.now();
    final remaining = unit.effectiveExpiresAt.difference(now);
    final color = OxwaldColors.expiryColor(remaining, isOpened: unit.isOpened);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: OxwaldColors.surfaceElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '#$index • ${unit.quantityLabel.isNotEmpty ? unit.quantityLabel : '1 шт'}',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: OxwaldColors.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              if (unit.isOpened)
                const _InfoPill(
                  label: 'Вскрыто',
                  color: OxwaldColors.amberWarning,
                ),
              if (unit.hasChestnyZnak) ...[
                const SizedBox(width: 6),
                const _InfoPill(
                  label: 'ЧЗ проверен',
                  color: OxwaldColors.mintCyan,
                ),
              ],
              const Spacer(),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: 'Изменить срок годности',
                icon: const Icon(
                  Icons.edit_calendar_rounded,
                  size: 18,
                  color: OxwaldColors.textSecondary,
                ),
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: unit.sealedExpiresAt,
                    firstDate: DateTime(2023),
                    lastDate: DateTime(2035),
                  );
                  if (picked != null) {
                    await repo.updateUnitExpiry(
                      unit,
                      DateTime(picked.year, picked.month, picked.day, 23, 59),
                    );
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Годен до: ${OxwaldColors.formatShortDateRu(unit.effectiveExpiresAt)} '
            '(${OxwaldColors.formatRemainingRu(unit.effectiveExpiresAt)})',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          if (unit.isOpened)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                'После вскрытия: ${unit.afterOpenHours} ч (закрытый срок: ${OxwaldColors.formatNumericDate(unit.sealedExpiresAt)})',
                style: const TextStyle(
                  fontSize: 11,
                  color: OxwaldColors.textMuted,
                ),
              ),
            ),
          if (unit.serialCode.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                'Серийный ЧЗ: ${unit.serialCode}',
                style: const TextStyle(
                  fontSize: 11,
                  fontFamily: 'monospace',
                  color: OxwaldColors.textMuted,
                ),
              ),
            ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (!unit.isOpened)
                _ActionChipButton(
                  icon: Icons.content_cut_rounded,
                  label: 'Вскрыть',
                  color: OxwaldColors.amberWarning,
                  onTap: () => repo.openUnit(unit),
                )
              else
                _ActionChipButton(
                  icon: Icons.undo_rounded,
                  label: 'Отменить вскрытие',
                  color: OxwaldColors.textSecondary,
                  onTap: () => repo.unopenUnit(unit),
                ),
              for (final target in StorageZoneType.values)
                if (target != unit.storageZone)
                  _ActionChipButton(
                    key: Key('move-${unit.id}-to-${target.name}'),
                    icon: _zoneIcon(target),
                    label: _moveLabel(target),
                    color: OxwaldColors.electricBlue,
                    onTap: () => _moveTo(context, target),
                  ),
              _ActionChipButton(
                icon: Icons.check_rounded,
                label: 'Закончился',
                color: OxwaldColors.mintCyan,
                onTap: () => repo.completeUnit(
                  unit,
                  targetStatus: UnitStatusType.consumed,
                ),
              ),
              _ActionChipButton(
                icon: Icons.delete_outline_rounded,
                label: 'Выбросить',
                color: OxwaldColors.roseUrgent,
                onTap: () => repo.completeUnit(
                  unit,
                  targetStatus: UnitStatusType.discarded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final String label;
  final Color color;

  const _InfoPill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}

class _NutrientCell extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _NutrientCell({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: OxwaldColors.textMuted),
        ),
      ],
    );
  }
}

class _ActionChipButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionChipButton({
    super.key,
    required this.icon,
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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
