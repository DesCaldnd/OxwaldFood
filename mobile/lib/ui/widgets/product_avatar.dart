import 'package:material_ui/material_ui.dart';

import 'package:oxwaldfood/core/theme/oxwald_theme.dart';

class ProductAvatar extends StatelessWidget {
  final String imageUrl;
  final String iconKey;
  final double size;
  final int? countBadge;
  final bool hasChestnyZnak;

  const ProductAvatar({
    super.key,
    required this.imageUrl,
    required this.iconKey,
    this.size = 54,
    this.countBadge,
    this.hasChestnyZnak = false,
  });

  /// Offline Material icons for every key emitted by the local and server seeds.
  static const Map<String, IconData> iconByKey = {
    'dairy': Icons.local_drink_rounded,
    'milk': Icons.local_drink_rounded,
    'yogurt': Icons.icecream_rounded,
    'cottage_cheese': Icons.egg_alt_rounded,
    'cheese': Icons.bakery_dining_rounded,
    'butter': Icons.breakfast_dining_rounded,
    'bottle': Icons.local_drink_rounded,
    'drink': Icons.water_drop_rounded,
    'can': Icons.inventory_2_rounded,
    'oil': Icons.opacity_rounded,
    'vegetable': Icons.eco_rounded,
    'potato': Icons.eco_rounded,
    'carrot': Icons.eco_rounded,
    'onion': Icons.circle_rounded,
    'garlic': Icons.spa_rounded,
    'herb': Icons.grass_rounded,
    'greens': Icons.grass_rounded,
    'fruit': Icons.apple_rounded,
    'berry': Icons.bubble_chart_rounded,
    'meat': Icons.kebab_dining_rounded,
    'fish': Icons.set_meal_rounded,
    'egg': Icons.egg_rounded,
    'eggs': Icons.egg_rounded,
    'bread': Icons.breakfast_dining_rounded,
    'bakery': Icons.breakfast_dining_rounded,
    'grocery': Icons.rice_bowl_rounded,
    'sauce': Icons.liquor_rounded,
    'tomato': Icons.circle_rounded,
    'cucumber': Icons.eco_rounded,
    'pepper': Icons.local_fire_department_rounded,
    'cabbage': Icons.eco_rounded,
    'broccoli': Icons.forest_rounded,
    'zucchini': Icons.eco_rounded,
    'eggplant': Icons.eco_rounded,
    'salad': Icons.eco_rounded,
    'apple': Icons.apple_rounded,
    'pear': Icons.apple_rounded,
    'banana': Icons.food_bank_rounded,
    'orange': Icons.circle_rounded,
    'lemon': Icons.circle_rounded,
    'avocado': Icons.eco_rounded,
    'grape': Icons.bubble_chart_rounded,
    'semi-finished': Icons.fastfood_rounded,
    'semi_finished': Icons.fastfood_rounded,
    'food': Icons.restaurant_rounded,
  };

  static IconData iconForKey(String key) {
    return iconByKey[key.trim().toLowerCase()] ?? Icons.kitchen_rounded;
  }

  static Color accentForKey(String key) {
    switch (key) {
      case 'dairy':
      case 'drink':
        return OxwaldColors.electricBlue;
      case 'vegetable':
      case 'greens':
      case 'fruit':
        return OxwaldColors.mintCyan;
      case 'meat':
      case 'fish':
        return OxwaldColors.roseUrgent;
      case 'cheese':
      case 'eggs':
      case 'bakery':
        return OxwaldColors.amberWarning;
      default:
        return OxwaldColors.primaryVioletSoft;
    }
  }

  @override
  Widget build(BuildContext context) {
    final accent = accentForKey(iconKey);
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(size * 0.28),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  accent.withValues(alpha: 0.25),
                  OxwaldColors.surfaceElevated,
                ],
              ),
              border: Border.all(
                color: accent.withValues(alpha: 0.4),
                width: 1,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => _fallbackIcon(accent),
                  )
                : _fallbackIcon(accent),
          ),
          if (countBadge != null && countBadge! > 1)
            Positioned(
              right: -5,
              top: -5,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: OxwaldColors.primaryViolet,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: OxwaldColors.background,
                    width: 1.5,
                  ),
                ),
                child: Text(
                  '×$countBadge',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          if (hasChestnyZnak)
            Positioned(
              left: -4,
              bottom: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: OxwaldColors.mintCyan,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'ЧЗ',
                  style: TextStyle(
                    color: Color(0xFF06201D),
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _fallbackIcon(Color accent) {
    return Center(
      child: Icon(iconForKey(iconKey), color: accent, size: size * 0.5),
    );
  }
}
