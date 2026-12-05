import 'package:material_ui/material_ui.dart';
import 'package:oxwald_design/oxwald_design.dart' as design;
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';

class ShoppingScreen extends StatefulWidget {
  final FoodRepository repo;

  const ShoppingScreen({super.key, required this.repo});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  static const List<String> _dayLabels = [
    'Пн',
    'Вт',
    'Ср',
    'Чт',
    'Пт',
    'Сб',
    'Вс',
  ];

  final _itemTitleController = TextEditingController();
  final _itemQtyController = TextEditingController();
  String? _selectedListId;

  @override
  void dispose() {
    _itemTitleController.dispose();
    _itemQtyController.dispose();
    super.dispose();
  }

  ShoppingListModel? _currentList(List<ShoppingListModel> lists) {
    if (lists.isEmpty) return null;
    if (_selectedListId != null) {
      final match = lists.where((l) => l.id == _selectedListId).firstOrNull;
      if (match != null) return match;
    }
    return lists.first;
  }

  Future<void> _addItem(ShoppingListModel list) async {
    final title = _itemTitleController.text.trim();
    if (title.isEmpty) return;
    final qty = _itemQtyController.text.trim();
    _itemTitleController.clear();
    _itemQtyController.clear();
    await widget.repo.addShoppingItem(
      listId: list.id,
      title: title,
      quantityLabel: qty,
    );
  }

  Future<void> _createNewList() async {
    final ctrl = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Новый список покупок'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Например: Пятёрочка / Дача',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(ctrl.text.trim()),
            child: const Text('Создать'),
          ),
        ],
      ),
    );
    if (name != null && name.isNotEmpty) {
      final created = await widget.repo.upsertShoppingList(
        title: name,
        reminderDaysMask: 64,
        reminderTime: '11:00',
      );
      setState(() => _selectedListId = created.id);
    }
  }

  Future<void> _toggleReminderDay(ShoppingListModel list, int bitIndex) async {
    final nextMask = list.reminderDaysMask ^ (1 << bitIndex);
    await widget.repo.upsertShoppingList(
      id: list.id,
      title: list.title,
      reminderDaysMask: nextMask,
      reminderTime: list.reminderTime,
    );
  }

  Future<void> _pickReminderTime(ShoppingListModel list) async {
    final parts = list.reminderTime.split(':');
    final initHour = parts.length == 2 ? (int.tryParse(parts[0]) ?? 11) : 11;
    final initMinute = parts.length == 2 ? (int.tryParse(parts[1]) ?? 0) : 0;

    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: initHour, minute: initMinute),
    );
    if (picked == null) return;
    final formatted =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
    await widget.repo.upsertShoppingList(
      id: list.id,
      title: list.title,
      reminderDaysMask: list.reminderDaysMask,
      reminderTime: formatted,
    );
  }

  Future<void> _showShareSheet(ShoppingListModel initialList) async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      builder: (ctx) => AnimatedBuilder(
        animation: widget.repo,
        builder: (ctx, _) {
          final live =
              widget.repo.shoppingLists
                  .where((l) => l.id == initialList.id)
                  .firstOrNull ??
              initialList;
          final hasLink = live.shareUrl.isNotEmpty;

          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Поделиться: «${live.title}»',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Отправьте интерактивную веб-ссылку или текстовый чек-лист в мессенджер.',
                  style: TextStyle(
                    fontSize: 13,
                    color: OxwaldColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 14),
                if (hasLink) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: OxwaldColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: OxwaldColors.mintCyan.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.link_rounded,
                          color: OxwaldColors.mintCyan,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            live.shareUrl,
                            style: const TextStyle(
                              fontSize: 13,
                              color: OxwaldColors.mintCyan,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Копировать ссылку',
                          icon: const Icon(Icons.copy_rounded, size: 18),
                          onPressed: () {
                            Clipboard.setData(
                              ClipboardData(text: live.shareUrl),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Ссылка скопирована'),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => widget.repo.revokeShareLink(live),
                          child: const Text('Отключить ссылку'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () =>
                              Share.share(live.formatChecklistText()),
                          icon: const Icon(Icons.share_rounded),
                          label: const Text('Отправить'),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  FilledButton.icon(
                    onPressed: () =>
                        widget.repo.enableShareLink(live, editable: true),
                    icon: const Icon(Icons.public_rounded),
                    label: const Text('Включить живую веб-ссылку'),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () => Share.share(live.formatChecklistText()),
                    icon: const Icon(Icons.share_rounded),
                    label: const Text('Поделиться текстом списка'),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OxwaldDesignScope(
      child: AnimatedBuilder(
        animation: widget.repo,
        builder: (context, _) {
          final lists = widget.repo.shoppingLists;
          final current = _currentList(lists);

          if (current == null) {
            return Center(
              child: FilledButton.icon(
                onPressed: _createNewList,
                icon: const Icon(Icons.add_shopping_cart_rounded),
                label: const Text('Создать первый список покупок'),
              ),
            );
          }

          final unchecked = current.uncheckedItems;
          final checked = current.checkedItems;

          return Column(
            children: [
              // Lists selector row
              SizedBox(
                height: 52,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  children: [
                    ...lists.map((l) {
                      final selected = l.id == current.id;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(
                            '${l.title} (${l.uncheckedItems.length})',
                          ),
                          selected: selected,
                          onSelected: (_) =>
                              setState(() => _selectedListId = l.id),
                        ),
                      );
                    }),
                    ActionChip(
                      avatar: const Icon(Icons.add_rounded, size: 16),
                      label: const Text('Список'),
                      onPressed: _createNewList,
                    ),
                  ],
                ),
              ),

              // Recurring Push Reminder Bar + Share button
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                child: design.OxwaldCard(
                  padding: const EdgeInsets.all(12),
                  borderRadius: BorderRadius.circular(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.notifications_active_rounded,
                            size: 16,
                            color: OxwaldColors.mintCyan,
                          ),
                          const SizedBox(width: 6),
                          const Expanded(
                            child: Text(
                              'Напоминание о покупках',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: () => _pickReminderTime(current),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: OxwaldColors.electricBlue.withValues(
                                  alpha: 0.2,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                current.reminderTime,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  color: OxwaldColors.electricBlue,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            tooltip: 'Поделиться списком',
                            icon: const Icon(
                              Icons.share_rounded,
                              size: 19,
                              color: OxwaldColors.mintCyan,
                            ),
                            onPressed: () => _showShareSheet(current),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(7, (idx) {
                          final active =
                              (current.reminderDaysMask & (1 << idx)) != 0;
                          return InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => _toggleReminderDay(current, idx),
                            child: Container(
                              width: 38,
                              height: 30,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: active
                                    ? OxwaldColors.primaryViolet
                                    : OxwaldColors.surfaceElevated,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: active
                                      ? OxwaldColors.primaryVioletSoft
                                      : OxwaldColors.borderViolet,
                                ),
                              ),
                              child: Text(
                                _dayLabels[idx],
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: active
                                      ? Colors.white
                                      : OxwaldColors.textSecondary,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),

              // Add Item Input Row
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: TextField(
                        controller: _itemTitleController,
                        onSubmitted: (_) => _addItem(current),
                        decoration: const InputDecoration(
                          hintText: 'Добавить продукт...',
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 1,
                      child: TextField(
                        controller: _itemQtyController,
                        onSubmitted: (_) => _addItem(current),
                        decoration: const InputDecoration(
                          hintText: 'Кол-во',
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      style: IconButton.styleFrom(
                        backgroundColor: OxwaldColors.electricBlue,
                        minimumSize: const Size(44, 44),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.add_rounded, color: Colors.white),
                      onPressed: () => _addItem(current),
                    ),
                  ],
                ),
              ),

              // Checklist Items
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 90),
                  children: [
                    if (unchecked.isEmpty && checked.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: OxwaldColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: OxwaldColors.borderViolet),
                        ),
                        child: const Text(
                          'Список пуст — добавьте продукты выше',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: OxwaldColors.textSecondary),
                        ),
                      ),
                    ...unchecked.map(
                      (item) => _ShoppingItemTile(
                        item: item,
                        onToggle: () => widget.repo.toggleShoppingItem(item),
                        onDelete: () => widget.repo.deleteShoppingItem(item.id),
                      ),
                    ),
                    if (checked.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text(
                            'Куплено (${checked.length})',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: OxwaldColors.textMuted,
                            ),
                          ),
                          const Spacer(),
                          TextButton.icon(
                            onPressed: () =>
                                widget.repo.uncheckAllItems(current.id),
                            icon: const Icon(
                              Icons.restart_alt_rounded,
                              size: 16,
                            ),
                            label: const Text('Сбросить галочки'),
                          ),
                        ],
                      ),
                      ...checked.map(
                        (item) => _ShoppingItemTile(
                          item: item,
                          onToggle: () => widget.repo.toggleShoppingItem(item),
                          onDelete: () =>
                              widget.repo.deleteShoppingItem(item.id),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ShoppingItemTile extends StatelessWidget {
  final ShoppingItemModel item;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const _ShoppingItemTile({
    required this.item,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: design.OxwaldCard(
        padding: EdgeInsets.zero,
        backgroundColor: item.isChecked
            ? OxwaldColors.surface.withValues(alpha: 0.65)
            : OxwaldColors.surface,
        child: Material(
          type: MaterialType.transparency,
          child: ListTile(
            dense: true,
            leading: Checkbox(
              value: item.isChecked,
              activeColor: OxwaldColors.mintCyan,
              checkColor: const Color(0xFF06201D),
              onChanged: (_) => onToggle(),
            ),
            title: Text(
              item.title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                decoration: item.isChecked ? TextDecoration.lineThrough : null,
                color: item.isChecked
                    ? OxwaldColors.textMuted
                    : OxwaldColors.textPrimary,
              ),
            ),
            subtitle: item.quantityLabel.isNotEmpty
                ? Text(
                    item.quantityLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      color: OxwaldColors.textSecondary,
                    ),
                  )
                : null,
            trailing: IconButton(
              icon: const Icon(
                Icons.delete_outline_rounded,
                size: 18,
                color: OxwaldColors.textMuted,
              ),
              onPressed: onDelete,
            ),
            onTap: onToggle,
          ),
        ),
      ),
    );
  }
}
