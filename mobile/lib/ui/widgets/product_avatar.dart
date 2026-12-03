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

  static IconData iconForKey(String key) {
    switch (key) {
      case 'dairy':
        return Icons.local_drink_rounded;
      case 'cheese':
        return Icons.bakery_dining_rounded;
      case 'meat':
        return Icons.kebab_dining_rounded;
      case 'fish':
        return Icons.set_meal_rounded;
      case 'vegetable':
        return Icons.eco_rounded;
      case 'fruit':
        return Icons.spa_rounded;
      case 'greens':
        return Icons.grass_rounded;
      case 'eggs':
        return Icons.egg_rounded;
      case 'bakery':
        return Icons.breakfast_dining_rounded;
      case 'grocery':
        return Icons.rice_bowl_rounded;
      case 'drink':
        return Icons.water_drop_rounded;
      case 'sauce':
        return Icons.liquor_rounded;
      default:
        return Icons.kitchen_rounded;
    }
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
              border: Border.all(color: accent.withValues(alpha: 0.4), width: 1),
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
                  border: Border.all(color: OxwaldColors.background, width: 1.5),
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
      child: Icon(
        iconForKey(iconKey),
        color: accent,
        size: size * 0.5,
      ),
    );
  }
}
