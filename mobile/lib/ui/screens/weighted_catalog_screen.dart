import 'package:material_ui/material_ui.dart';
import 'package:oxwald_design/oxwald_design.dart' as design;

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/local/local_db.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ui/widgets/product_avatar.dart';

class WeightedCatalogScreen extends StatefulWidget {
  final FoodRepository repo;

  const WeightedCatalogScreen({super.key, required this.repo});

  @override
  State<WeightedCatalogScreen> createState() => _WeightedCatalogScreenState();
}

class _WeightedCatalogScreenState extends State<WeightedCatalogScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  StorageZoneType _selectedZone = StorageZoneType.fridge;
  int _selectedWeightGrams = 1000;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _quickAdd(CatalogProductModel product) async {
    if (_selectedZone == StorageZoneType.freezer) {
      final eval = FreezeEvaluation.evaluate(
        product.freezePolicy,
        customNote: product.freezeNoteRu,
      );
      if (eval.isForbidden) {
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Row(
              children: [
                Icon(Icons.block_rounded, color: OxwaldColors.roseUrgent),
                SizedBox(width: 8),
                Expanded(child: Text('Нельзя в морозилку')),
              ],
            ),
            content: Text(
              eval.messageRu,
              style: const TextStyle(color: OxwaldColors.textSecondary),
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('Понятно'),
              ),
            ],
          ),
        );
        return;
      }
      if (eval.requiresConfirmation) {
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Предупреждение о заморозке'),
            content: Text(eval.messageRu),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: const Text('Отмена'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: const Text('Добавить в морозилку'),
              ),
            ],
          ),
        );
        if (ok != true) return;
      }
    }

    final days = product.shelfDaysForZone(_selectedZone);
    final expiresAt = DateTime.now().add(Duration(days: days));

    await widget.repo.addUnit(
      product: product,
      storageZone: _selectedZone,
      sealedExpiresAt: expiresAt,
      weightGrams: _selectedWeightGrams,
      quantityLabel: _formatWeight(_selectedWeightGrams),
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '✓ Добавлено: ${product.title} (${_formatWeight(_selectedWeightGrams)}) → ${_selectedZone.titleRu} (+$days дн.)',
          ),
        ),
      );
    }
  }

  Future<void> _showCreateWeightedDialog() async {
    final titleCtrl = TextEditingController();
    final varietyCtrl = TextEditingController();
    CategoryModel selectedCat = widget.repo.categories.isNotEmpty
        ? widget.repo.categories.first
        : LocalDb.defaultCategories.first;

    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          title: const Text('Новый весовой продукт'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Название (напр. Кабачки)',
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: varietyCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Сорт / уточнение (необяз.)',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<CategoryModel>(
                  initialValue: selectedCat,
                  decoration: const InputDecoration(labelText: 'Категория'),
                  items: widget.repo.categories
                      .map(
                        (c) =>
                            DropdownMenuItem(value: c, child: Text(c.titleRu)),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setModalState(() => selectedCat = v);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Отмена'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Создать'),
            ),
          ],
        ),
      ),
    );

    if (created == true && titleCtrl.text.trim().isNotEmpty) {
      await widget.repo.createLocalProduct(
        title: titleCtrl.text.trim(),
        variety: varietyCtrl.text.trim(),
        isWeighted: true,
        category: selectedCat,
      );
    }
  }

  String _formatWeight(int grams) {
    if (grams >= 1000) {
      final kg = grams / 1000.0;
      return kg == kg.roundToDouble()
          ? '${kg.toInt()} кг'
          : '${kg.toStringAsFixed(1)} кг';
    }
    return '$grams г';
  }

  @override
  Widget build(BuildContext context) {
    return OxwaldDesignScope(
      child: AnimatedBuilder(
        animation: widget.repo,
        builder: (context, _) {
          final q = _query.trim().toLowerCase();
          final weighted = widget.repo.catalogProducts.where((p) {
            if (!p.isWeighted) return false;
            if (q.isEmpty) return true;
            return p.title.toLowerCase().contains(q) ||
                p.variety.toLowerCase().contains(q) ||
                p.categoryTitleRu.toLowerCase().contains(q);
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (v) => setState(() => _query = v),
                            decoration: InputDecoration(
                              hintText: 'Поиск: картофель, томаты, яблоки...',
                              prefixIcon: const Icon(Icons.search_rounded),
                              suffixIcon: _query.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(Icons.clear_rounded),
                                      onPressed: () {
                                        _searchController.clear();
                                        setState(() => _query = '');
                                      },
                                    )
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filled(
                          style: IconButton.styleFrom(
                            backgroundColor: OxwaldColors.primaryViolet,
                            minimumSize: const Size(48, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          tooltip: 'Добавить свой весовой продукт',
                          icon: const Icon(
                            Icons.add_rounded,
                            color: Colors.white,
                          ),
                          onPressed: _showCreateWeightedDialog,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Storage Zone & Weight selector
                    Row(
                      children: [
                        Expanded(
                          child: SegmentedButton<StorageZoneType>(
                            showSelectedIcon: false,
                            style: ButtonStyle(
                              visualDensity: VisualDensity.compact,
                              backgroundColor: WidgetStateProperty.resolveWith((
                                states,
                              ) {
                                return states.contains(WidgetState.selected)
                                    ? OxwaldColors.electricBlue
                                    : OxwaldColors.surface;
                              }),
                            ),
                            segments: const [
                              ButtonSegment(
                                value: StorageZoneType.fridge,
                                label: Text(
                                  'Холод.',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                              ButtonSegment(
                                value: StorageZoneType.pantry,
                                label: Text(
                                  'Полка',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                              ButtonSegment(
                                value: StorageZoneType.freezer,
                                label: Text(
                                  'Мороз.',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                            selected: {_selectedZone},
                            onSelectionChanged: (s) =>
                                setState(() => _selectedZone = s.first),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          const Text(
                            'Вес: ',
                            style: TextStyle(
                              fontSize: 12,
                              color: OxwaldColors.textSecondary,
                            ),
                          ),
                          ...[250, 500, 1000, 1500, 2000].map((g) {
                            final selected = _selectedWeightGrams == g;
                            return Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: ChoiceChip(
                                label: Text(_formatWeight(g)),
                                selected: selected,
                                onSelected: (_) =>
                                    setState(() => _selectedWeightGrams = g),
                                visualDensity: VisualDensity.compact,
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: weighted.isEmpty
                    ? const Center(
                        child: Text(
                          'Ничего не найдено в весовом каталоге',
                          style: TextStyle(color: OxwaldColors.textSecondary),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
                        itemCount: weighted.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final product = weighted[index];
                          final isFreezeForbidden =
                              _selectedZone == StorageZoneType.freezer &&
                              product.freezePolicy ==
                                  FreezePolicyType.forbidden;
                          final autoDays = product.shelfDaysForZone(
                            _selectedZone,
                          );

                          return design.OxwaldCard(
                            padding: EdgeInsets.zero,
                            child: Material(
                              type: MaterialType.transparency,
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                leading: ProductAvatar(
                                  imageUrl: product.imageUrl,
                                  iconKey: product.iconKey,
                                  size: 48,
                                ),
                                title: Text(
                                  product.displayName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                    color: OxwaldColors.textPrimary,
                                  ),
                                ),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Row(
                                    children: [
                                      Icon(
                                        isFreezeForbidden
                                            ? Icons.block_rounded
                                            : Icons.auto_awesome_rounded,
                                        size: 14,
                                        color: isFreezeForbidden
                                            ? OxwaldColors.roseUrgent
                                            : OxwaldColors.mintCyan,
                                      ),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          isFreezeForbidden
                                              ? 'Заморозка запрещена'
                                              : 'Авто-срок: +$autoDays дн. (${_selectedZone.titleRu})',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: isFreezeForbidden
                                                ? OxwaldColors.roseUrgent
                                                : OxwaldColors.mintCyan,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                trailing: FilledButton(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: isFreezeForbidden
                                        ? OxwaldColors.roseUrgent.withValues(
                                            alpha: 0.25,
                                          )
                                        : OxwaldColors.electricBlue,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    minimumSize: Size.zero,
                                  ),
                                  onPressed: () => _quickAdd(product),
                                  child: Text(
                                    isFreezeForbidden ? 'Нельзя' : '+ Добавить',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
