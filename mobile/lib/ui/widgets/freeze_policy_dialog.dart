import 'package:material_ui/material_ui.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';

Future<bool> showFreezePolicyFlow({
  required BuildContext context,
  required FoodRepository repo,
  required InventoryUnitModel unit,
}) async {
  final eval = await repo.moveUnitToZone(unit, StorageZoneType.freezer, forceFreeze: false);

  if (!context.mounted) return false;

  if (eval.canMoveImmediately) {
    final days = unit.product.shelfDaysFreezer > 0 ? unit.product.shelfDaysFreezer : 90;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('❄ «${unit.product.title}» в морозилке (+$days дн.)'),
      ),
    );
    return true;
  }

  if (eval.isForbidden) {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.block_rounded, color: OxwaldColors.roseUrgent),
            SizedBox(width: 10),
            Expanded(child: Text('Нельзя замораживать')),
          ],
        ),
        content: Text(
          eval.messageRu,
          style: const TextStyle(color: OxwaldColors.textSecondary, height: 1.4),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Понятно'),
          ),
        ],
      ),
    );
    return false;
  }

  if (eval.requiresConfirmation) {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: OxwaldColors.amberWarning),
            SizedBox(width: 10),
            Expanded(child: Text('Изменится текстура')),
          ],
        ),
        content: Text(
          eval.messageRu,
          style: const TextStyle(color: OxwaldColors.textSecondary, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: OxwaldColors.amberWarning),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Заморозить всё равно'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await repo.moveUnitToZone(unit, StorageZoneType.freezer, forceFreeze: true);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('❄ «${unit.product.title}» перемещено в морозилку')),
        );
      }
      return true;
    }
  }

  return false;
}
