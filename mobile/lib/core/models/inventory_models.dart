import 'package:fixnum/fixnum.dart';
import 'package:oxwaldfood/gen/oxwaldfood/v1/oxwaldfood.pb.dart' as pb;

enum StorageZoneType {
  fridge,
  freezer,
  pantry;

  String get titleRu {
    switch (this) {
      case StorageZoneType.fridge:
        return 'Холодильник';
      case StorageZoneType.freezer:
        return 'Морозилка';
      case StorageZoneType.pantry:
        return 'Полка';
    }
  }

  String get dbValue => name;

  pb.StorageZone toProto() {
    switch (this) {
      case StorageZoneType.fridge:
        return pb.StorageZone.STORAGE_ZONE_FRIDGE;
      case StorageZoneType.freezer:
        return pb.StorageZone.STORAGE_ZONE_FREEZER;
      case StorageZoneType.pantry:
        return pb.StorageZone.STORAGE_ZONE_PANTRY;
    }
  }

  static StorageZoneType fromProto(pb.StorageZone zone) {
    switch (zone) {
      case pb.StorageZone.STORAGE_ZONE_FREEZER:
        return StorageZoneType.freezer;
      case pb.StorageZone.STORAGE_ZONE_PANTRY:
        return StorageZoneType.pantry;
      case pb.StorageZone.STORAGE_ZONE_FRIDGE:
      default:
        return StorageZoneType.fridge;
    }
  }

  static StorageZoneType fromDb(String? v) {
    switch (v) {
      case 'freezer':
        return StorageZoneType.freezer;
      case 'pantry':
        return StorageZoneType.pantry;
      case 'fridge':
      default:
        return StorageZoneType.fridge;
    }
  }
}

enum ExpiryPolicyType {
  autoByCategory,
  packageDate;

  pb.ExpiryPolicy toProto() => this == ExpiryPolicyType.autoByCategory
      ? pb.ExpiryPolicy.EXPIRY_POLICY_AUTO_BY_CATEGORY
      : pb.ExpiryPolicy.EXPIRY_POLICY_PACKAGE_DATE;

  static ExpiryPolicyType fromProto(pb.ExpiryPolicy p) {
    return p == pb.ExpiryPolicy.EXPIRY_POLICY_AUTO_BY_CATEGORY
        ? ExpiryPolicyType.autoByCategory
        : ExpiryPolicyType.packageDate;
  }

  static ExpiryPolicyType fromDb(String? v) {
    return v == 'autoByCategory' ? ExpiryPolicyType.autoByCategory : ExpiryPolicyType.packageDate;
  }
}

enum FreezePolicyType {
  allowed,
  warnQuality,
  forbidden;

  String get titleRu {
    switch (this) {
      case FreezePolicyType.allowed:
        return 'Можно замораживать';
      case FreezePolicyType.warnQuality:
        return 'Ухудшается текстура';
      case FreezePolicyType.forbidden:
        return 'Заморозка запрещена';
    }
  }

  pb.FreezePolicy toProto() {
    switch (this) {
      case FreezePolicyType.allowed:
        return pb.FreezePolicy.FREEZE_POLICY_ALLOWED;
      case FreezePolicyType.warnQuality:
        return pb.FreezePolicy.FREEZE_POLICY_WARN_QUALITY;
      case FreezePolicyType.forbidden:
        return pb.FreezePolicy.FREEZE_POLICY_FORBIDDEN;
    }
  }

  static FreezePolicyType fromProto(pb.FreezePolicy p) {
    switch (p) {
      case pb.FreezePolicy.FREEZE_POLICY_FORBIDDEN:
        return FreezePolicyType.forbidden;
      case pb.FreezePolicy.FREEZE_POLICY_WARN_QUALITY:
        return FreezePolicyType.warnQuality;
      case pb.FreezePolicy.FREEZE_POLICY_ALLOWED:
      default:
        return FreezePolicyType.allowed;
    }
  }

  static FreezePolicyType fromDb(String? v) {
    switch (v) {
      case 'forbidden':
        return FreezePolicyType.forbidden;
      case 'warnQuality':
        return FreezePolicyType.warnQuality;
      case 'allowed':
      default:
        return FreezePolicyType.allowed;
    }
  }
}

enum UnitStatusType {
  inStock,
  consumed,
  discarded;

  pb.UnitStatus toProto() {
    switch (this) {
      case UnitStatusType.inStock:
        return pb.UnitStatus.UNIT_STATUS_IN_STOCK;
      case UnitStatusType.consumed:
        return pb.UnitStatus.UNIT_STATUS_CONSUMED;
      case UnitStatusType.discarded:
        return pb.UnitStatus.UNIT_STATUS_DISCARDED;
    }
  }

  static UnitStatusType fromProto(pb.UnitStatus s) {
    switch (s) {
      case pb.UnitStatus.UNIT_STATUS_CONSUMED:
        return UnitStatusType.consumed;
      case pb.UnitStatus.UNIT_STATUS_DISCARDED:
        return UnitStatusType.discarded;
      case pb.UnitStatus.UNIT_STATUS_IN_STOCK:
      default:
        return UnitStatusType.inStock;
    }
  }

  static UnitStatusType fromDb(String? v) {
    switch (v) {
      case 'consumed':
        return UnitStatusType.consumed;
      case 'discarded':
        return UnitStatusType.discarded;
      case 'inStock':
      default:
        return UnitStatusType.inStock;
    }
  }
}

class FreezeEvaluation {
  final bool canMoveImmediately;
  final bool requiresConfirmation;
  final bool isForbidden;
  final String messageRu;

  const FreezeEvaluation({
    required this.canMoveImmediately,
    required this.requiresConfirmation,
    required this.isForbidden,
    required this.messageRu,
  });

  static FreezeEvaluation evaluate(
    FreezePolicyType policy, {
    String customNote = '',
    bool forceFreeze = false,
  }) {
    switch (policy) {
      case FreezePolicyType.allowed:
        return FreezeEvaluation(
          canMoveImmediately: true,
          requiresConfirmation: false,
          isForbidden: false,
          messageRu: customNote.isNotEmpty
              ? customNote
              : 'Перемещено в морозилку. Срок хранения продлён.',
        );
      case FreezePolicyType.warnQuality:
        if (forceFreeze) {
          return FreezeEvaluation(
            canMoveImmediately: true,
            requiresConfirmation: false,
            isForbidden: false,
            messageRu: customNote.isNotEmpty
                ? customNote
                : 'Заморожено с предупреждением о текстуре.',
          );
        }
        return FreezeEvaluation(
          canMoveImmediately: false,
          requiresConfirmation: true,
          isForbidden: false,
          messageRu: customNote.isNotEmpty
              ? customNote
              : 'После разморозки может измениться вкус или текстура. Всё равно заморозить?',
        );
      case FreezePolicyType.forbidden:
        return FreezeEvaluation(
          canMoveImmediately: false,
          requiresConfirmation: false,
          isForbidden: true,
          messageRu: customNote.isNotEmpty
              ? customNote
              : 'Этот продукт нельзя замораживать (риск порчи или разрыва упаковки).',
        );
    }
  }
}

class CategoryModel {
  final String id;
  final String slug;
  final String titleRu;
  final bool requiresChestnyZnak;
  final ExpiryPolicyType expiryPolicy;
  final FreezePolicyType freezePolicy;
  final String freezeNoteRu;
  final int shelfDaysFridge;
  final int shelfDaysPantry;
  final int shelfDaysFreezer;
  final int afterOpenHours;
  final String iconKey;
  final StorageZoneType defaultZone;

  const CategoryModel({
    required this.id,
    required this.slug,
    required this.titleRu,
    required this.requiresChestnyZnak,
    required this.expiryPolicy,
    required this.freezePolicy,
    required this.freezeNoteRu,
    required this.shelfDaysFridge,
    required this.shelfDaysPantry,
    required this.shelfDaysFreezer,
    required this.afterOpenHours,
    required this.iconKey,
    required this.defaultZone,
  });

  int shelfDaysForZone(StorageZoneType zone) {
    switch (zone) {
      case StorageZoneType.fridge:
        return shelfDaysFridge > 0 ? shelfDaysFridge : 7;
      case StorageZoneType.pantry:
        return shelfDaysPantry > 0 ? shelfDaysPantry : 14;
      case StorageZoneType.freezer:
        return shelfDaysFreezer > 0 ? shelfDaysFreezer : 90;
    }
  }

  factory CategoryModel.fromProto(pb.Category c) => CategoryModel(
        id: c.id,
        slug: c.slug,
        titleRu: c.titleRu,
        requiresChestnyZnak: c.requiresChestnyZnak,
        expiryPolicy: ExpiryPolicyType.fromProto(c.expiryPolicy),
        freezePolicy: FreezePolicyType.fromProto(c.freezePolicy),
        freezeNoteRu: c.freezeNoteRu,
        shelfDaysFridge: c.shelfDaysFridge,
        shelfDaysPantry: c.shelfDaysPantry,
        shelfDaysFreezer: c.shelfDaysFreezer,
        afterOpenHours: c.afterOpenHours,
        iconKey: c.iconKey,
        defaultZone: StorageZoneType.fromProto(c.defaultZone),
      );

  Map<String, Object?> toDb() => {
        'id': id,
        'slug': slug,
        'title_ru': titleRu,
        'requires_chestny_znak': requiresChestnyZnak ? 1 : 0,
        'expiry_policy': expiryPolicy.name,
        'freeze_policy': freezePolicy.name,
        'freeze_note_ru': freezeNoteRu,
        'shelf_days_fridge': shelfDaysFridge,
        'shelf_days_pantry': shelfDaysPantry,
        'shelf_days_freezer': shelfDaysFreezer,
        'after_open_hours': afterOpenHours,
        'icon_key': iconKey,
        'default_zone': defaultZone.dbValue,
      };

  factory CategoryModel.fromDb(Map<String, Object?> m) => CategoryModel(
        id: m['id'] as String,
        slug: (m['slug'] as String?) ?? '',
        titleRu: (m['title_ru'] as String?) ?? '',
        requiresChestnyZnak: (m['requires_chestny_znak'] as int? ?? 0) == 1,
        expiryPolicy: ExpiryPolicyType.fromDb(m['expiry_policy'] as String?),
        freezePolicy: FreezePolicyType.fromDb(m['freeze_policy'] as String?),
        freezeNoteRu: (m['freeze_note_ru'] as String?) ?? '',
        shelfDaysFridge: (m['shelf_days_fridge'] as int?) ?? 7,
        shelfDaysPantry: (m['shelf_days_pantry'] as int?) ?? 14,
        shelfDaysFreezer: (m['shelf_days_freezer'] as int?) ?? 90,
        afterOpenHours: (m['after_open_hours'] as int?) ?? 72,
        iconKey: (m['icon_key'] as String?) ?? 'food',
        defaultZone: StorageZoneType.fromDb(m['default_zone'] as String?),
      );
}

class CatalogProductModel {
  final String id;
  final String gtin;
  final bool isWeighted;
  final String title;
  final String variety;
  final String brand;
  final String categoryId;
  final String categoryTitleRu;
  final String imageUrl;
  final double kcal100g;
  final double proteins100g;
  final double fats100g;
  final double carbs100g;
  final String nutriscore;
  final bool requiresChestnyZnak;
  final ExpiryPolicyType expiryPolicy;
  final FreezePolicyType freezePolicy;
  final String freezeNoteRu;
  final int shelfDaysFridge;
  final int shelfDaysPantry;
  final int shelfDaysFreezer;
  final int afterOpenHours;
  final String iconKey;
  final StorageZoneType defaultZone;
  final String source;

  const CatalogProductModel({
    required this.id,
    required this.gtin,
    required this.isWeighted,
    required this.title,
    this.variety = '',
    this.brand = '',
    required this.categoryId,
    this.categoryTitleRu = '',
    this.imageUrl = '',
    this.kcal100g = 0,
    this.proteins100g = 0,
    this.fats100g = 0,
    this.carbs100g = 0,
    this.nutriscore = '',
    this.requiresChestnyZnak = false,
    this.expiryPolicy = ExpiryPolicyType.packageDate,
    this.freezePolicy = FreezePolicyType.allowed,
    this.freezeNoteRu = '',
    this.shelfDaysFridge = 7,
    this.shelfDaysPantry = 14,
    this.shelfDaysFreezer = 90,
    this.afterOpenHours = 72,
    this.iconKey = 'food',
    this.defaultZone = StorageZoneType.fridge,
    this.source = 'local',
  });

  String get displayName => variety.isNotEmpty ? '$title ($variety)' : title;

  int shelfDaysForZone(StorageZoneType zone) {
    switch (zone) {
      case StorageZoneType.fridge:
        return shelfDaysFridge > 0 ? shelfDaysFridge : 7;
      case StorageZoneType.pantry:
        return shelfDaysPantry > 0 ? shelfDaysPantry : 14;
      case StorageZoneType.freezer:
        return shelfDaysFreezer > 0 ? shelfDaysFreezer : 90;
    }
  }

  factory CatalogProductModel.fromProto(pb.CatalogProduct p) => CatalogProductModel(
        id: p.id,
        gtin: p.gtin,
        isWeighted: p.isWeighted,
        title: p.title,
        variety: p.variety,
        brand: p.brand,
        categoryId: p.categoryId,
        categoryTitleRu: p.categoryTitleRu,
        imageUrl: p.imageUrl,
        kcal100g: p.kcal100g,
        proteins100g: p.proteins100g,
        fats100g: p.fats100g,
        carbs100g: p.carbs100g,
        nutriscore: p.nutriscore,
        requiresChestnyZnak: p.requiresChestnyZnak,
        expiryPolicy: ExpiryPolicyType.fromProto(p.expiryPolicy),
        freezePolicy: FreezePolicyType.fromProto(p.freezePolicy),
        freezeNoteRu: p.freezeNoteRu,
        shelfDaysFridge: p.shelfDaysFridge,
        shelfDaysPantry: p.shelfDaysPantry,
        shelfDaysFreezer: p.shelfDaysFreezer,
        afterOpenHours: p.afterOpenHours,
        iconKey: p.iconKey,
        defaultZone: StorageZoneType.fromProto(p.defaultZone),
        source: p.source,
      );

  Map<String, Object?> toDb() => {
        'id': id,
        'gtin': gtin,
        'is_weighted': isWeighted ? 1 : 0,
        'title': title,
        'variety': variety,
        'brand': brand,
        'category_id': categoryId,
        'category_title_ru': categoryTitleRu,
        'image_url': imageUrl,
        'kcal_100g': kcal100g,
        'proteins_100g': proteins100g,
        'fats_100g': fats100g,
        'carbs_100g': carbs100g,
        'nutriscore': nutriscore,
        'requires_chestny_znak': requiresChestnyZnak ? 1 : 0,
        'expiry_policy': expiryPolicy.name,
        'freeze_policy': freezePolicy.name,
        'freeze_note_ru': freezeNoteRu,
        'shelf_days_fridge': shelfDaysFridge,
        'shelf_days_pantry': shelfDaysPantry,
        'shelf_days_freezer': shelfDaysFreezer,
        'after_open_hours': afterOpenHours,
        'icon_key': iconKey,
        'default_zone': defaultZone.dbValue,
        'source': source,
      };

  factory CatalogProductModel.fromDb(Map<String, Object?> m) => CatalogProductModel(
        id: m['id'] as String,
        gtin: (m['gtin'] as String?) ?? '',
        isWeighted: (m['is_weighted'] as int? ?? 0) == 1,
        title: (m['title'] as String?) ?? '',
        variety: (m['variety'] as String?) ?? '',
        brand: (m['brand'] as String?) ?? '',
        categoryId: (m['category_id'] as String?) ?? '',
        categoryTitleRu: (m['category_title_ru'] as String?) ?? '',
        imageUrl: (m['image_url'] as String?) ?? '',
        kcal100g: (m['kcal_100g'] as num?)?.toDouble() ?? 0,
        proteins100g: (m['proteins_100g'] as num?)?.toDouble() ?? 0,
        fats100g: (m['fats_100g'] as num?)?.toDouble() ?? 0,
        carbs100g: (m['carbs_100g'] as num?)?.toDouble() ?? 0,
        nutriscore: (m['nutriscore'] as String?) ?? '',
        requiresChestnyZnak: (m['requires_chestny_znak'] as int? ?? 0) == 1,
        expiryPolicy: ExpiryPolicyType.fromDb(m['expiry_policy'] as String?),
        freezePolicy: FreezePolicyType.fromDb(m['freeze_policy'] as String?),
        freezeNoteRu: (m['freeze_note_ru'] as String?) ?? '',
        shelfDaysFridge: (m['shelf_days_fridge'] as int?) ?? 7,
        shelfDaysPantry: (m['shelf_days_pantry'] as int?) ?? 14,
        shelfDaysFreezer: (m['shelf_days_freezer'] as int?) ?? 90,
        afterOpenHours: (m['after_open_hours'] as int?) ?? 72,
        iconKey: (m['icon_key'] as String?) ?? 'food',
        defaultZone: StorageZoneType.fromDb(m['default_zone'] as String?),
        source: (m['source'] as String?) ?? 'local',
      );
}

DateTime calculateEffectiveExpiry({
  required DateTime sealedExpiresAt,
  required bool isOpened,
  DateTime? openedAt,
  required int afterOpenHours,
}) {
  if (!isOpened || openedAt == null || afterOpenHours <= 0) {
    return sealedExpiresAt;
  }
  final afterOpenLimit = openedAt.add(Duration(hours: afterOpenHours));
  return afterOpenLimit.isBefore(sealedExpiresAt) ? afterOpenLimit : sealedExpiresAt;
}

class InventoryUnitModel {
  final String id;
  final String productId;
  final CatalogProductModel product;
  final StorageZoneType storageZone;
  final int weightGrams;
  final String quantityLabel;
  final String serialCode;
  final bool hasChestnyZnak;
  final DateTime addedAt;
  final DateTime sealedExpiresAt;
  final bool isOpened;
  final DateTime? openedAt;
  final int afterOpenHours;
  final DateTime effectiveExpiresAt;
  final UnitStatusType status;
  final DateTime? closedAt;
  final DateTime updatedAt;

  const InventoryUnitModel({
    required this.id,
    required this.productId,
    required this.product,
    required this.storageZone,
    this.weightGrams = 0,
    this.quantityLabel = '',
    this.serialCode = '',
    this.hasChestnyZnak = false,
    required this.addedAt,
    required this.sealedExpiresAt,
    this.isOpened = false,
    this.openedAt,
    this.afterOpenHours = 72,
    required this.effectiveExpiresAt,
    this.status = UnitStatusType.inStock,
    this.closedAt,
    required this.updatedAt,
  });

  InventoryUnitModel copyWith({
    StorageZoneType? storageZone,
    int? weightGrams,
    String? quantityLabel,
    DateTime? sealedExpiresAt,
    bool? isOpened,
    DateTime? openedAt,
    bool clearOpenedAt = false,
    int? afterOpenHours,
    DateTime? effectiveExpiresAt,
    UnitStatusType? status,
    DateTime? closedAt,
    bool clearClosedAt = false,
    DateTime? updatedAt,
  }) {
    final nextOpened = isOpened ?? this.isOpened;
    final nextOpenedAt = clearOpenedAt ? null : (openedAt ?? this.openedAt);
    final nextSealed = sealedExpiresAt ?? this.sealedExpiresAt;
    final nextAfterOpen = afterOpenHours ?? this.afterOpenHours;
    final nextEffective = effectiveExpiresAt ??
        calculateEffectiveExpiry(
          sealedExpiresAt: nextSealed,
          isOpened: nextOpened,
          openedAt: nextOpenedAt,
          afterOpenHours: nextAfterOpen,
        );

    return InventoryUnitModel(
      id: id,
      productId: productId,
      product: product,
      storageZone: storageZone ?? this.storageZone,
      weightGrams: weightGrams ?? this.weightGrams,
      quantityLabel: quantityLabel ?? this.quantityLabel,
      serialCode: serialCode,
      hasChestnyZnak: hasChestnyZnak,
      addedAt: addedAt,
      sealedExpiresAt: nextSealed,
      isOpened: nextOpened,
      openedAt: nextOpenedAt,
      afterOpenHours: nextAfterOpen,
      effectiveExpiresAt: nextEffective,
      status: status ?? this.status,
      closedAt: clearClosedAt ? null : (closedAt ?? this.closedAt),
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  factory InventoryUnitModel.fromProto(pb.InventoryUnit u) {
    final prod = CatalogProductModel.fromProto(u.product);
    return InventoryUnitModel(
      id: u.id,
      productId: u.productId,
      product: prod,
      storageZone: StorageZoneType.fromProto(u.storageZone),
      weightGrams: u.weightGrams,
      quantityLabel: u.quantityLabel,
      serialCode: u.serialCode,
      hasChestnyZnak: u.hasChestnyZnak,
      addedAt: DateTime.fromMillisecondsSinceEpoch(u.addedAtUnix.toInt() * 1000),
      sealedExpiresAt: DateTime.fromMillisecondsSinceEpoch(u.sealedExpiresAtUnix.toInt() * 1000),
      isOpened: u.isOpened,
      openedAt: u.openedAtUnix > 0
          ? DateTime.fromMillisecondsSinceEpoch(u.openedAtUnix.toInt() * 1000)
          : null,
      afterOpenHours: u.afterOpenHours,
      effectiveExpiresAt:
          DateTime.fromMillisecondsSinceEpoch(u.effectiveExpiresAtUnix.toInt() * 1000),
      status: UnitStatusType.fromProto(u.status),
      closedAt: u.closedAtUnix > 0
          ? DateTime.fromMillisecondsSinceEpoch(u.closedAtUnix.toInt() * 1000)
          : null,
      updatedAt: DateTime.fromMillisecondsSinceEpoch(u.updatedAtUnix.toInt() * 1000),
    );
  }

  pb.AddUnitInput toAddProto() => pb.AddUnitInput(
        clientUnitId: id,
        productId: productId,
        storageZone: storageZone.toProto(),
        weightGrams: weightGrams,
        quantityLabel: quantityLabel,
        serialCode: serialCode,
        hasChestnyZnak: hasChestnyZnak,
        sealedExpiresAtUnix: Int64(sealedExpiresAt.millisecondsSinceEpoch ~/ 1000),
        afterOpenHours: afterOpenHours,
      );

  Map<String, Object?> toDb() => {
        'id': id,
        'product_id': productId,
        'storage_zone': storageZone.dbValue,
        'weight_grams': weightGrams,
        'quantity_label': quantityLabel,
        'serial_code': serialCode,
        'has_chestny_znak': hasChestnyZnak ? 1 : 0,
        'added_at_unix': addedAt.millisecondsSinceEpoch ~/ 1000,
        'sealed_expires_at_unix': sealedExpiresAt.millisecondsSinceEpoch ~/ 1000,
        'is_opened': isOpened ? 1 : 0,
        'opened_at_unix': openedAt != null ? openedAt!.millisecondsSinceEpoch ~/ 1000 : 0,
        'after_open_hours': afterOpenHours,
        'effective_expires_at_unix': effectiveExpiresAt.millisecondsSinceEpoch ~/ 1000,
        'status': status.name,
        'closed_at_unix': closedAt != null ? closedAt!.millisecondsSinceEpoch ~/ 1000 : 0,
        'updated_at_unix': updatedAt.millisecondsSinceEpoch ~/ 1000,
      };

  factory InventoryUnitModel.fromDb(Map<String, Object?> m, CatalogProductModel product) {
    final openedUnix = (m['opened_at_unix'] as int?) ?? 0;
    final closedUnix = (m['closed_at_unix'] as int?) ?? 0;
    return InventoryUnitModel(
      id: m['id'] as String,
      productId: m['product_id'] as String,
      product: product,
      storageZone: StorageZoneType.fromDb(m['storage_zone'] as String?),
      weightGrams: (m['weight_grams'] as int?) ?? 0,
      quantityLabel: (m['quantity_label'] as String?) ?? '',
      serialCode: (m['serial_code'] as String?) ?? '',
      hasChestnyZnak: (m['has_chestny_znak'] as int? ?? 0) == 1,
      addedAt: DateTime.fromMillisecondsSinceEpoch(((m['added_at_unix'] as int?) ?? 0) * 1000),
      sealedExpiresAt:
          DateTime.fromMillisecondsSinceEpoch(((m['sealed_expires_at_unix'] as int?) ?? 0) * 1000),
      isOpened: (m['is_opened'] as int? ?? 0) == 1,
      openedAt: openedUnix > 0 ? DateTime.fromMillisecondsSinceEpoch(openedUnix * 1000) : null,
      afterOpenHours: (m['after_open_hours'] as int?) ?? 72,
      effectiveExpiresAt: DateTime.fromMillisecondsSinceEpoch(
          ((m['effective_expires_at_unix'] as int?) ?? 0) * 1000),
      status: UnitStatusType.fromDb(m['status'] as String?),
      closedAt: closedUnix > 0 ? DateTime.fromMillisecondsSinceEpoch(closedUnix * 1000) : null,
      updatedAt: DateTime.fromMillisecondsSinceEpoch(((m['updated_at_unix'] as int?) ?? 0) * 1000),
    );
  }
}

/// FEFO grouped stack of identical products in the same storage zone.
class ProductStack {
  final String productId;
  final StorageZoneType storageZone;
  final CatalogProductModel product;
  final List<InventoryUnitModel> units;

  ProductStack({
    required this.productId,
    required this.storageZone,
    required this.product,
    required List<InventoryUnitModel> units,
  }) : units = List<InventoryUnitModel>.unmodifiable(
          List<InventoryUnitModel>.from(units)
            ..sort((a, b) => a.effectiveExpiresAt.compareTo(b.effectiveExpiresAt)),
        );

  String get stackKey => '${productId}__${storageZone.dbValue}';
  int get totalCount => units.length;
  int get openedCount => units.where((u) => u.isOpened).length;
  int get sealedCount => units.where((u) => !u.isOpened).length;
  bool get hasAnyOpened => openedCount > 0;
  bool get hasAnyChestnyZnak => units.any((u) => u.hasChestnyZnak);

  DateTime get earliestExpiry => units.first.effectiveExpiresAt;
  DateTime? get nextExpiry => units.length > 1 ? units[1].effectiveExpiresAt : null;

  int get totalWeightGrams => units.fold(0, (sum, u) => sum + u.weightGrams);

  /// FEFO: pick the sealed unit with the earliest sealed expiry date.
  InventoryUnitModel? pickUnitToOpen() {
    final sealed = units.where((u) => !u.isOpened).toList()
      ..sort((a, b) => a.sealedExpiresAt.compareTo(b.sealedExpiresAt));
    return sealed.isEmpty ? null : sealed.first;
  }

  /// FEFO: prefer an opened unit (earliest effective expiry), otherwise earliest sealed unit.
  InventoryUnitModel? pickUnitToComplete() {
    if (units.isEmpty) return null;
    final opened = units.where((u) => u.isOpened).toList()
      ..sort((a, b) => a.effectiveExpiresAt.compareTo(b.effectiveExpiresAt));
    if (opened.isNotEmpty) return opened.first;
    return units.first;
  }

  /// FEFO: prefer a sealed unit with earliest sealed expiry (fallback to earliest unit).
  InventoryUnitModel? pickUnitToFreeze() {
    if (units.isEmpty) return null;
    final sealed = units.where((u) => !u.isOpened).toList()
      ..sort((a, b) => a.sealedExpiresAt.compareTo(b.sealedExpiresAt));
    if (sealed.isNotEmpty) return sealed.first;
    return units.first;
  }

  static List<ProductStack> groupUnits(List<InventoryUnitModel> units) {
    final active = units.where((u) => u.status == UnitStatusType.inStock);
    final grouped = <String, List<InventoryUnitModel>>{};
    for (final unit in active) {
      final key = '${unit.productId}__${unit.storageZone.dbValue}';
      grouped.putIfAbsent(key, () => []).add(unit);
    }

    final stacks = grouped.values
        .map((list) => ProductStack(
              productId: list.first.productId,
              storageZone: list.first.storageZone,
              product: list.first.product,
              units: list,
            ))
        .toList();

    stacks.sort((a, b) => a.earliestExpiry.compareTo(b.earliestExpiry));
    return stacks;
  }
}

class ShoppingItemModel {
  final String id;
  final String listId;
  final String title;
  final String quantityLabel;
  final bool isChecked;
  final int sortOrder;
  final DateTime updatedAt;

  const ShoppingItemModel({
    required this.id,
    required this.listId,
    required this.title,
    this.quantityLabel = '',
    this.isChecked = false,
    this.sortOrder = 0,
    required this.updatedAt,
  });

  ShoppingItemModel copyWith({
    String? title,
    String? quantityLabel,
    bool? isChecked,
    int? sortOrder,
    DateTime? updatedAt,
  }) =>
      ShoppingItemModel(
        id: id,
        listId: listId,
        title: title ?? this.title,
        quantityLabel: quantityLabel ?? this.quantityLabel,
        isChecked: isChecked ?? this.isChecked,
        sortOrder: sortOrder ?? this.sortOrder,
        updatedAt: updatedAt ?? DateTime.now(),
      );

  factory ShoppingItemModel.fromProto(pb.ShoppingListItem i) => ShoppingItemModel(
        id: i.id,
        listId: i.listId,
        title: i.title,
        quantityLabel: i.quantityLabel,
        isChecked: i.isChecked,
        sortOrder: i.sortOrder,
        updatedAt: DateTime.fromMillisecondsSinceEpoch(i.updatedAtUnix.toInt() * 1000),
      );

  Map<String, Object?> toDb() => {
        'id': id,
        'list_id': listId,
        'title': title,
        'quantity_label': quantityLabel,
        'is_checked': isChecked ? 1 : 0,
        'sort_order': sortOrder,
        'updated_at_unix': updatedAt.millisecondsSinceEpoch ~/ 1000,
      };

  factory ShoppingItemModel.fromDb(Map<String, Object?> m) => ShoppingItemModel(
        id: m['id'] as String,
        listId: m['list_id'] as String,
        title: (m['title'] as String?) ?? '',
        quantityLabel: (m['quantity_label'] as String?) ?? '',
        isChecked: (m['is_checked'] as int? ?? 0) == 1,
        sortOrder: (m['sort_order'] as int?) ?? 0,
        updatedAt: DateTime.fromMillisecondsSinceEpoch(((m['updated_at_unix'] as int?) ?? 0) * 1000),
      );
}

class ShoppingListModel {
  final String id;
  final String title;
  final String shareToken;
  final String shareUrl;
  final bool shareEditable;
  final int reminderDaysMask; // bit 0 = Mon ... bit 6 = Sun (64 = Sunday)
  final String reminderTime; // "HH:MM"
  final List<ShoppingItemModel> items;
  final DateTime updatedAt;

  const ShoppingListModel({
    required this.id,
    required this.title,
    this.shareToken = '',
    this.shareUrl = '',
    this.shareEditable = true,
    this.reminderDaysMask = 64,
    this.reminderTime = '11:00',
    this.items = const [],
    required this.updatedAt,
  });

  List<ShoppingItemModel> get uncheckedItems =>
      items.where((i) => !i.isChecked).toList()..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

  List<ShoppingItemModel> get checkedItems =>
      items.where((i) => i.isChecked).toList()..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

  ShoppingListModel copyWith({
    String? title,
    String? shareToken,
    String? shareUrl,
    bool? shareEditable,
    int? reminderDaysMask,
    String? reminderTime,
    List<ShoppingItemModel>? items,
    DateTime? updatedAt,
  }) =>
      ShoppingListModel(
        id: id,
        title: title ?? this.title,
        shareToken: shareToken ?? this.shareToken,
        shareUrl: shareUrl ?? this.shareUrl,
        shareEditable: shareEditable ?? this.shareEditable,
        reminderDaysMask: reminderDaysMask ?? this.reminderDaysMask,
        reminderTime: reminderTime ?? this.reminderTime,
        items: items ?? this.items,
        updatedAt: updatedAt ?? DateTime.now(),
      );

  factory ShoppingListModel.fromProto(pb.ShoppingList l) => ShoppingListModel(
        id: l.id,
        title: l.title,
        shareToken: l.shareToken,
        shareUrl: l.shareUrl,
        shareEditable: l.shareEditable,
        reminderDaysMask: l.reminderDaysMask,
        reminderTime: l.reminderTime.isNotEmpty ? l.reminderTime : '11:00',
        items: l.items.map(ShoppingItemModel.fromProto).toList(),
        updatedAt: DateTime.fromMillisecondsSinceEpoch(l.updatedAtUnix.toInt() * 1000),
      );

  Map<String, Object?> toDb() => {
        'id': id,
        'title': title,
        'share_token': shareToken,
        'share_url': shareUrl,
        'share_editable': shareEditable ? 1 : 0,
        'reminder_days_mask': reminderDaysMask,
        'reminder_time': reminderTime,
        'updated_at_unix': updatedAt.millisecondsSinceEpoch ~/ 1000,
      };

  factory ShoppingListModel.fromDb(Map<String, Object?> m, List<ShoppingItemModel> items) =>
      ShoppingListModel(
        id: m['id'] as String,
        title: (m['title'] as String?) ?? '',
        shareToken: (m['share_token'] as String?) ?? '',
        shareUrl: (m['share_url'] as String?) ?? '',
        shareEditable: (m['share_editable'] as int? ?? 1) == 1,
        reminderDaysMask: (m['reminder_days_mask'] as int?) ?? 64,
        reminderTime: (m['reminder_time'] as String?) ?? '11:00',
        items: items,
        updatedAt: DateTime.fromMillisecondsSinceEpoch(((m['updated_at_unix'] as int?) ?? 0) * 1000),
      );

  String formatChecklistText() {
    final buf = StringBuffer('🛒 $title\n');
    for (final item in uncheckedItems) {
      final qty = item.quantityLabel.isNotEmpty ? ' — ${item.quantityLabel}' : '';
      buf.writeln('☐ ${item.title}$qty');
    }
    if (checkedItems.isNotEmpty) {
      buf.writeln('\nКуплено:');
      for (final item in checkedItems) {
        final qty = item.quantityLabel.isNotEmpty ? ' — ${item.quantityLabel}' : '';
        buf.writeln('☑ ${item.title}$qty');
      }
    }
    if (shareUrl.isNotEmpty) {
      buf.writeln('\nИнтерактивный список: $shareUrl');
    }
    return buf.toString().trim();
  }
}

class DeviceInfoModel {
  final String id;
  final String name;
  final DateTime createdAt;
  final DateTime lastSeenAt;
  final bool isCurrent;

  const DeviceInfoModel({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.lastSeenAt,
    required this.isCurrent,
  });

  factory DeviceInfoModel.fromProto(pb.DeviceInfo d) => DeviceInfoModel(
        id: d.id,
        name: d.name,
        createdAt: DateTime.fromMillisecondsSinceEpoch(d.createdAtUnix.toInt() * 1000),
        lastSeenAt: DateTime.fromMillisecondsSinceEpoch(d.lastSeenAtUnix.toInt() * 1000),
        isCurrent: d.isCurrent,
      );
}

class PendingOpModel {
  final int? id;
  final String opType;
  final String payloadJson;
  final int createdAtUnix;

  const PendingOpModel({
    this.id,
    required this.opType,
    required this.payloadJson,
    required this.createdAtUnix,
  });

  Map<String, Object?> toDb() => {
        if (id != null) 'id': id,
        'op_type': opType,
        'payload_json': payloadJson,
        'created_at_unix': createdAtUnix,
      };

  factory PendingOpModel.fromDb(Map<String, Object?> m) => PendingOpModel(
        id: m['id'] as int?,
        opType: m['op_type'] as String,
        payloadJson: m['payload_json'] as String,
        createdAtUnix: (m['created_at_unix'] as int?) ?? 0,
      );
}

class ScanResolutionModel {
  final pb.ScanCodeType detectedType;
  final bool foundInCatalog;
  final CatalogProductModel? product;
  final bool needsChestnyZnak;
  final bool chestnyZnakVerified;
  final String extractedGtin;
  final String serialCode;
  final int weightGrams;
  final String weightedPluPrefix;
  final bool needsManualExpiry;
  final DateTime? suggestedExpiresAt;
  final String expirySource;
  final StorageZoneType suggestedZone;
  final String warningMessage;

  const ScanResolutionModel({
    required this.detectedType,
    required this.foundInCatalog,
    this.product,
    this.needsChestnyZnak = false,
    this.chestnyZnakVerified = false,
    this.extractedGtin = '',
    this.serialCode = '',
    this.weightGrams = 0,
    this.weightedPluPrefix = '',
    this.needsManualExpiry = false,
    this.suggestedExpiresAt,
    this.expirySource = '',
    this.suggestedZone = StorageZoneType.fridge,
    this.warningMessage = '',
  });

  factory ScanResolutionModel.fromProto(pb.ResolveScanResponse r) => ScanResolutionModel(
        detectedType: r.detectedType,
        foundInCatalog: r.foundInCatalog,
        product: r.hasProduct() && r.product.id.isNotEmpty
            ? CatalogProductModel.fromProto(r.product)
            : null,
        needsChestnyZnak: r.needsChestnyZnak,
        chestnyZnakVerified: r.chestnyZnakVerified,
        extractedGtin: r.extractedGtin,
        serialCode: r.serialCode,
        weightGrams: r.weightGrams,
        weightedPluPrefix: r.weightedPluPrefix,
        needsManualExpiry: r.needsManualExpiry,
        suggestedExpiresAt: r.suggestedExpiresAtUnix > 0
            ? DateTime.fromMillisecondsSinceEpoch(r.suggestedExpiresAtUnix.toInt() * 1000)
            : null,
        expirySource: r.expirySource,
        suggestedZone: StorageZoneType.fromProto(r.suggestedZone),
        warningMessage: r.warningMessage,
      );
}
