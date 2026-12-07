import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';
import 'package:oxwald_design/oxwald_design.dart' as design;

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';

class ExpiryTimeline extends StatefulWidget {
  final List<ProductStack> stacks;
  final ValueChanged<ProductStack> onSelectStack;

  const ExpiryTimeline({
    super.key,
    required this.stacks,
    required this.onSelectStack,
  });

  @override
  State<ExpiryTimeline> createState() => _ExpiryTimelineState();
}

class _ExpiryTimelineState extends State<ExpiryTimeline> {
  static const List<int> _horizons = [7, 14, 30, 90];
  int _selectedHorizonDays = 14;

  @override
  Widget build(BuildContext context) {
    final now = clock.now();
    final cutoff = now.add(Duration(days: _selectedHorizonDays));
    final visible = widget.stacks
        .where((s) => s.earliestExpiry.isBefore(cutoff))
        .toList();
    final textScale = MediaQuery.textScalerOf(context).scale(1.0);
    final cardHeight = 92.0 + (textScale - 1.0).clamp(0.0, 1.5) * 80.0;

    return OxwaldDesignScope(
      child: design.OxwaldCard(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.timeline_rounded,
                  color: OxwaldColors.mintCyan,
                  size: 18,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Шкала сроков годности',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: OxwaldColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: _horizons.map((days) {
                final selected = days == _selectedHorizonDays;
                return InkWell(
                  key: Key('expiry-horizon-$days'),
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => setState(() => _selectedHorizonDays = days),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? OxwaldColors.electricBlue
                          : OxwaldColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '$daysд',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: selected
                            ? Colors.white
                            : OxwaldColors.textSecondary,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            if (visible.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  'В выбранном горизонте нет истекающих продуктов',
                  style: TextStyle(
                    fontSize: 13,
                    color: OxwaldColors.textSecondary,
                  ),
                ),
              )
            else
              SizedBox(
                height: cardHeight,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: visible.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final stack = visible[index];
                    final remaining = stack.earliestExpiry.difference(now);
                    final color = OxwaldColors.expiryColor(
                      remaining,
                      isOpened: stack.hasAnyOpened,
                    );
                    final progress =
                        (remaining.inHours / (_selectedHorizonDays * 24)).clamp(
                          0.06,
                          1.0,
                        );

                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => widget.onSelectStack(stack),
                      child: Container(
                        width: 148,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: OxwaldColors.surfaceElevated,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: color.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    stack.product.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: OxwaldColors.textPrimary,
                                    ),
                                  ),
                                ),
                                if (stack.totalCount > 1) ...[
                                  const SizedBox(width: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                      vertical: 1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: OxwaldColors.primaryViolet,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      '×${stack.totalCount}',
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              OxwaldColors.formatRemainingRu(
                                stack.earliestExpiry,
                                now: now,
                              ),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: color,
                              ),
                            ),
                            const Spacer(),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 6,
                                backgroundColor: OxwaldColors.background,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  color,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              stack.hasAnyOpened
                                  ? 'Вскрыто: ${stack.openedCount} • ${stack.storageZone.titleRu}'
                                  : stack.storageZone.titleRu,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10,
                                color: OxwaldColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
