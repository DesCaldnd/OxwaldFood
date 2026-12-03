import 'package:flutter_test/flutter_test.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';

void main() {
  final milkProduct = const CatalogProductModel(
    id: 'prod-milk',
    gtin: '4607025392408',
    isWeighted: false,
    title: 'Молоко 3.2%',
    categoryId: 'cat-dairy',
    freezePolicy: FreezePolicyType.warnQuality,
    afterOpenHours: 72,
  );

  final cucumberProduct = const CatalogProductModel(
    id: 'prod-cucumber',
    gtin: '',
    isWeighted: true,
    title: 'Огурцы',
    categoryId: 'cat-fresh-veg',
    freezePolicy: FreezePolicyType.forbidden,
    freezeNoteRu: 'Огурцы нельзя замораживать',
  );

  final baseNow = DateTime(2026, 12, 3, 10, 0);

  InventoryUnitModel makeUnit({
    required String id,
    required CatalogProductModel product,
    StorageZoneType zone = StorageZoneType.fridge,
    required DateTime sealedExpiry,
    bool isOpened = false,
    DateTime? openedAt,
    int afterOpenHours = 72,
    UnitStatusType status = UnitStatusType.inStock,
  }) {
    final effective = calculateEffectiveExpiry(
      sealedExpiresAt: sealedExpiry,
      isOpened: isOpened,
      openedAt: openedAt,
      afterOpenHours: afterOpenHours,
    );
    return InventoryUnitModel(
      id: id,
      productId: product.id,
      product: product,
      storageZone: zone,
      addedAt: baseNow,
      sealedExpiresAt: sealedExpiry,
      isOpened: isOpened,
      openedAt: openedAt,
      afterOpenHours: afterOpenHours,
      effectiveExpiresAt: effective,
      status: status,
      updatedAt: baseNow,
    );
  }

  group('FEFO Stacking & Expiry Recalculation', () {
    test('groups identical products in same zone into ×N stack and separates zones', () {
      final units = [
        makeUnit(
          id: 'u1',
          product: milkProduct,
          zone: StorageZoneType.fridge,
          sealedExpiry: baseNow.add(const Duration(days: 5)),
        ),
        makeUnit(
          id: 'u2',
          product: milkProduct,
          zone: StorageZoneType.fridge,
          sealedExpiry: baseNow.add(const Duration(days: 2)),
        ),
        makeUnit(
          id: 'u3',
          product: milkProduct,
          zone: StorageZoneType.freezer,
          sealedExpiry: baseNow.add(const Duration(days: 60)),
        ),
        makeUnit(
          id: 'u4-consumed',
          product: milkProduct,
          zone: StorageZoneType.fridge,
          sealedExpiry: baseNow.add(const Duration(days: 1)),
          status: UnitStatusType.consumed,
        ),
      ];

      final stacks = ProductStack.groupUnits(units);
      expect(stacks.length, 2);

      // Sorted by earliest expiry: fridge stack first
      final fridgeStack = stacks.first;
      expect(fridgeStack.storageZone, StorageZoneType.fridge);
      expect(fridgeStack.totalCount, 2);
      expect(fridgeStack.earliestExpiry, baseNow.add(const Duration(days: 2)));
      expect(fridgeStack.nextExpiry, baseNow.add(const Duration(days: 5)));
    });

    test('FEFO picks earliest sealed unit to open and opened unit first to complete', () {
      final sealedEarly = makeUnit(
        id: 'u-sealed-early',
        product: milkProduct,
        sealedExpiry: baseNow.add(const Duration(days: 3)),
      );
      final sealedLate = makeUnit(
        id: 'u-sealed-late',
        product: milkProduct,
        sealedExpiry: baseNow.add(const Duration(days: 8)),
      );
      final openedLaterSealed = makeUnit(
        id: 'u-opened',
        product: milkProduct,
        sealedExpiry: baseNow.add(const Duration(days: 10)),
        isOpened: true,
        openedAt: baseNow,
        afterOpenHours: 48,
      );

      final stack = ProductStack(
        productId: milkProduct.id,
        storageZone: StorageZoneType.fridge,
        product: milkProduct,
        units: [sealedLate, sealedEarly, openedLaterSealed],
      );

      expect(stack.openedCount, 1);
      expect(stack.sealedCount, 2);
      expect(stack.pickUnitToOpen()?.id, 'u-sealed-early');
      expect(stack.pickUnitToComplete()?.id, 'u-opened');
      expect(stack.pickUnitToFreeze()?.id, 'u-sealed-early');
    });

    test('calculateEffectiveExpiry applies min(sealed, opened + after_open_hours)', () {
      final openedAt = DateTime(2026, 12, 3, 10, 0);
      final farSealed = DateTime(2026, 12, 20, 23, 59);
      final nearSealed = DateTime(2026, 12, 4, 10, 0);

      // Opened + 72h (Dec 6) is earlier than Dec 20 -> Dec 6
      final eff1 = calculateEffectiveExpiry(
        sealedExpiresAt: farSealed,
        isOpened: true,
        openedAt: openedAt,
        afterOpenHours: 72,
      );
      expect(eff1, DateTime(2026, 12, 6, 10, 0));

      // Opened + 72h (Dec 6) is later than Dec 4 -> keep Dec 4 (never extends sealed expiry!)
      final eff2 = calculateEffectiveExpiry(
        sealedExpiresAt: nearSealed,
        isOpened: true,
        openedAt: openedAt,
        afterOpenHours: 72,
      );
      expect(eff2, nearSealed);
    });

    test('FreezeEvaluation enforces allowed, warnQuality, and forbidden rules', () {
      final allowed = FreezeEvaluation.evaluate(FreezePolicyType.allowed);
      expect(allowed.canMoveImmediately, isTrue);
      expect(allowed.requiresConfirmation, isFalse);
      expect(allowed.isForbidden, isFalse);

      final warnNoForce = FreezeEvaluation.evaluate(FreezePolicyType.warnQuality);
      expect(warnNoForce.canMoveImmediately, isFalse);
      expect(warnNoForce.requiresConfirmation, isTrue);

      final warnForced =
          FreezeEvaluation.evaluate(FreezePolicyType.warnQuality, forceFreeze: true);
      expect(warnForced.canMoveImmediately, isTrue);

      final forbidden = FreezeEvaluation.evaluate(
        cucumberProduct.freezePolicy,
        customNote: cucumberProduct.freezeNoteRu,
        forceFreeze: true,
      );
      expect(forbidden.canMoveImmediately, isFalse);
      expect(forbidden.isForbidden, isTrue);
      expect(forbidden.messageRu, contains('Огурцы'));
    });
  });
}
