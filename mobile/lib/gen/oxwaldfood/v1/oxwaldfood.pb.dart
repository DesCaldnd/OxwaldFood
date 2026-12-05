// This is a generated file - do not edit.
//
// Generated from oxwaldfood/v1/oxwaldfood.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'oxwaldfood.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'oxwaldfood.pbenum.dart';

/// Authentication is provided by OxwaldPass. Every Food RPC requires an
/// ECOSYSTEM access token with issuer https://oxwald.ru/pass and audience
/// oxwald.food. Public health and token-based web sharing are HTTP-only.
class EmptyResponse extends $pb.GeneratedMessage {
  factory EmptyResponse() => EmptyResponse._();

  EmptyResponse._();

  factory EmptyResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmptyResponse()..mergeFromBuffer(data, registry);
  factory EmptyResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EmptyResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EmptyResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: EmptyResponse.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmptyResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EmptyResponse copyWith(void Function(EmptyResponse) updates) =>
      super.copyWith((message) => updates(message as EmptyResponse))
          as EmptyResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EmptyResponse() / EmptyResponse.new instead')
  static EmptyResponse create() => EmptyResponse._();
  static $pb.GeneratedMessage $_createMessage() => EmptyResponse._();
  @$core.override
  EmptyResponse createEmptyInstance() => EmptyResponse._();
  @$core.pragma('dart2js:noInline')
  static EmptyResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EmptyResponse>(
          EmptyResponse.create);
  static EmptyResponse? _defaultInstance;
}

/// USER.scope_id is always the authenticated JWT sub. FAMILY.scope_id is a
/// family ID whose current membership is verified against OxwaldPass.
class DataScope extends $pb.GeneratedMessage {
  factory DataScope({
    DataScopeType? type,
    $core.String? scopeId,
  }) {
    final result = DataScope._();
    if (type != null) result.type = type;
    if (scopeId != null) result.scopeId = scopeId;
    return result;
  }

  DataScope._();

  factory DataScope.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DataScope()..mergeFromBuffer(data, registry);
  factory DataScope.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DataScope()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DataScope',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: DataScope.create)
    ..aE<DataScopeType>(1, _omitFieldNames ? '' : 'type',
        enumValues: DataScopeType.values)
    ..aOS(2, _omitFieldNames ? '' : 'scopeId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataScope clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataScope copyWith(void Function(DataScope) updates) =>
      super.copyWith((message) => updates(message as DataScope)) as DataScope;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DataScope() / DataScope.new instead')
  static DataScope create() => DataScope._();
  static $pb.GeneratedMessage $_createMessage() => DataScope._();
  @$core.override
  DataScope createEmptyInstance() => DataScope._();
  @$core.pragma('dart2js:noInline')
  static DataScope getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DataScope>(DataScope.create);
  static DataScope? _defaultInstance;

  @$pb.TagNumber(1)
  DataScopeType get type => $_getN(0);
  @$pb.TagNumber(1)
  set type(DataScopeType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasType() => $_has(0);
  @$pb.TagNumber(1)
  void clearType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get scopeId => $_getSZ(1);
  @$pb.TagNumber(2)
  set scopeId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasScopeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearScopeId() => $_clearField(2);
}

class Category extends $pb.GeneratedMessage {
  factory Category({
    $core.String? id,
    $core.String? slug,
    $core.String? titleRu,
    $core.bool? requiresChestnyZnak,
    ExpiryPolicy? expiryPolicy,
    FreezePolicy? freezePolicy,
    $core.String? freezeNoteRu,
    $core.int? shelfDaysFridge,
    $core.int? shelfDaysPantry,
    $core.int? shelfDaysFreezer,
    $core.int? afterOpenHours,
    $core.String? iconKey,
    StorageZone? defaultZone,
  }) {
    final result = Category._();
    if (id != null) result.id = id;
    if (slug != null) result.slug = slug;
    if (titleRu != null) result.titleRu = titleRu;
    if (requiresChestnyZnak != null)
      result.requiresChestnyZnak = requiresChestnyZnak;
    if (expiryPolicy != null) result.expiryPolicy = expiryPolicy;
    if (freezePolicy != null) result.freezePolicy = freezePolicy;
    if (freezeNoteRu != null) result.freezeNoteRu = freezeNoteRu;
    if (shelfDaysFridge != null) result.shelfDaysFridge = shelfDaysFridge;
    if (shelfDaysPantry != null) result.shelfDaysPantry = shelfDaysPantry;
    if (shelfDaysFreezer != null) result.shelfDaysFreezer = shelfDaysFreezer;
    if (afterOpenHours != null) result.afterOpenHours = afterOpenHours;
    if (iconKey != null) result.iconKey = iconKey;
    if (defaultZone != null) result.defaultZone = defaultZone;
    return result;
  }

  Category._();

  factory Category.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Category()..mergeFromBuffer(data, registry);
  factory Category.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Category()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Category',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: Category.create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'slug')
    ..aOS(3, _omitFieldNames ? '' : 'titleRu')
    ..aOB(4, _omitFieldNames ? '' : 'requiresChestnyZnak')
    ..aE<ExpiryPolicy>(5, _omitFieldNames ? '' : 'expiryPolicy',
        enumValues: ExpiryPolicy.values)
    ..aE<FreezePolicy>(6, _omitFieldNames ? '' : 'freezePolicy',
        enumValues: FreezePolicy.values)
    ..aOS(7, _omitFieldNames ? '' : 'freezeNoteRu')
    ..aI(8, _omitFieldNames ? '' : 'shelfDaysFridge')
    ..aI(9, _omitFieldNames ? '' : 'shelfDaysPantry')
    ..aI(10, _omitFieldNames ? '' : 'shelfDaysFreezer')
    ..aI(11, _omitFieldNames ? '' : 'afterOpenHours')
    ..aOS(12, _omitFieldNames ? '' : 'iconKey')
    ..aE<StorageZone>(13, _omitFieldNames ? '' : 'defaultZone',
        enumValues: StorageZone.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Category clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Category copyWith(void Function(Category) updates) =>
      super.copyWith((message) => updates(message as Category)) as Category;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Category() / Category.new instead')
  static Category create() => Category._();
  static $pb.GeneratedMessage $_createMessage() => Category._();
  @$core.override
  Category createEmptyInstance() => Category._();
  @$core.pragma('dart2js:noInline')
  static Category getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Category>(Category.create);
  static Category? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get slug => $_getSZ(1);
  @$pb.TagNumber(2)
  set slug($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSlug() => $_has(1);
  @$pb.TagNumber(2)
  void clearSlug() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get titleRu => $_getSZ(2);
  @$pb.TagNumber(3)
  set titleRu($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitleRu() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitleRu() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get requiresChestnyZnak => $_getBF(3);
  @$pb.TagNumber(4)
  set requiresChestnyZnak($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRequiresChestnyZnak() => $_has(3);
  @$pb.TagNumber(4)
  void clearRequiresChestnyZnak() => $_clearField(4);

  @$pb.TagNumber(5)
  ExpiryPolicy get expiryPolicy => $_getN(4);
  @$pb.TagNumber(5)
  set expiryPolicy(ExpiryPolicy value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasExpiryPolicy() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpiryPolicy() => $_clearField(5);

  @$pb.TagNumber(6)
  FreezePolicy get freezePolicy => $_getN(5);
  @$pb.TagNumber(6)
  set freezePolicy(FreezePolicy value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasFreezePolicy() => $_has(5);
  @$pb.TagNumber(6)
  void clearFreezePolicy() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get freezeNoteRu => $_getSZ(6);
  @$pb.TagNumber(7)
  set freezeNoteRu($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFreezeNoteRu() => $_has(6);
  @$pb.TagNumber(7)
  void clearFreezeNoteRu() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get shelfDaysFridge => $_getIZ(7);
  @$pb.TagNumber(8)
  set shelfDaysFridge($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasShelfDaysFridge() => $_has(7);
  @$pb.TagNumber(8)
  void clearShelfDaysFridge() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get shelfDaysPantry => $_getIZ(8);
  @$pb.TagNumber(9)
  set shelfDaysPantry($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasShelfDaysPantry() => $_has(8);
  @$pb.TagNumber(9)
  void clearShelfDaysPantry() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get shelfDaysFreezer => $_getIZ(9);
  @$pb.TagNumber(10)
  set shelfDaysFreezer($core.int value) => $_setSignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasShelfDaysFreezer() => $_has(9);
  @$pb.TagNumber(10)
  void clearShelfDaysFreezer() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get afterOpenHours => $_getIZ(10);
  @$pb.TagNumber(11)
  set afterOpenHours($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasAfterOpenHours() => $_has(10);
  @$pb.TagNumber(11)
  void clearAfterOpenHours() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get iconKey => $_getSZ(11);
  @$pb.TagNumber(12)
  set iconKey($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasIconKey() => $_has(11);
  @$pb.TagNumber(12)
  void clearIconKey() => $_clearField(12);

  @$pb.TagNumber(13)
  StorageZone get defaultZone => $_getN(12);
  @$pb.TagNumber(13)
  set defaultZone(StorageZone value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasDefaultZone() => $_has(12);
  @$pb.TagNumber(13)
  void clearDefaultZone() => $_clearField(13);
}

class CatalogProduct extends $pb.GeneratedMessage {
  factory CatalogProduct({
    $core.String? id,
    $core.String? gtin,
    $core.bool? isWeighted,
    $core.String? title,
    $core.String? variety,
    $core.String? brand,
    $core.String? categoryId,
    $core.String? categoryTitleRu,
    $core.String? imageUrl,
    $core.double? kcal100g,
    $core.double? proteins100g,
    $core.double? fats100g,
    $core.double? carbs100g,
    $core.String? nutriscore,
    $core.bool? requiresChestnyZnak,
    ExpiryPolicy? expiryPolicy,
    FreezePolicy? freezePolicy,
    $core.String? freezeNoteRu,
    $core.int? shelfDaysFridge,
    $core.int? shelfDaysPantry,
    $core.int? shelfDaysFreezer,
    $core.int? afterOpenHours,
    $core.String? iconKey,
    StorageZone? defaultZone,
    $core.String? source,
  }) {
    final result = CatalogProduct._();
    if (id != null) result.id = id;
    if (gtin != null) result.gtin = gtin;
    if (isWeighted != null) result.isWeighted = isWeighted;
    if (title != null) result.title = title;
    if (variety != null) result.variety = variety;
    if (brand != null) result.brand = brand;
    if (categoryId != null) result.categoryId = categoryId;
    if (categoryTitleRu != null) result.categoryTitleRu = categoryTitleRu;
    if (imageUrl != null) result.imageUrl = imageUrl;
    if (kcal100g != null) result.kcal100g = kcal100g;
    if (proteins100g != null) result.proteins100g = proteins100g;
    if (fats100g != null) result.fats100g = fats100g;
    if (carbs100g != null) result.carbs100g = carbs100g;
    if (nutriscore != null) result.nutriscore = nutriscore;
    if (requiresChestnyZnak != null)
      result.requiresChestnyZnak = requiresChestnyZnak;
    if (expiryPolicy != null) result.expiryPolicy = expiryPolicy;
    if (freezePolicy != null) result.freezePolicy = freezePolicy;
    if (freezeNoteRu != null) result.freezeNoteRu = freezeNoteRu;
    if (shelfDaysFridge != null) result.shelfDaysFridge = shelfDaysFridge;
    if (shelfDaysPantry != null) result.shelfDaysPantry = shelfDaysPantry;
    if (shelfDaysFreezer != null) result.shelfDaysFreezer = shelfDaysFreezer;
    if (afterOpenHours != null) result.afterOpenHours = afterOpenHours;
    if (iconKey != null) result.iconKey = iconKey;
    if (defaultZone != null) result.defaultZone = defaultZone;
    if (source != null) result.source = source;
    return result;
  }

  CatalogProduct._();

  factory CatalogProduct.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CatalogProduct()..mergeFromBuffer(data, registry);
  factory CatalogProduct.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CatalogProduct()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CatalogProduct',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: CatalogProduct.create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'gtin')
    ..aOB(3, _omitFieldNames ? '' : 'isWeighted')
    ..aOS(4, _omitFieldNames ? '' : 'title')
    ..aOS(5, _omitFieldNames ? '' : 'variety')
    ..aOS(6, _omitFieldNames ? '' : 'brand')
    ..aOS(7, _omitFieldNames ? '' : 'categoryId')
    ..aOS(8, _omitFieldNames ? '' : 'categoryTitleRu')
    ..aOS(9, _omitFieldNames ? '' : 'imageUrl')
    ..aD(10, _omitFieldNames ? '' : 'kcal100g', protoName: 'kcal_100g')
    ..aD(11, _omitFieldNames ? '' : 'proteins100g', protoName: 'proteins_100g')
    ..aD(12, _omitFieldNames ? '' : 'fats100g', protoName: 'fats_100g')
    ..aD(13, _omitFieldNames ? '' : 'carbs100g', protoName: 'carbs_100g')
    ..aOS(14, _omitFieldNames ? '' : 'nutriscore')
    ..aOB(15, _omitFieldNames ? '' : 'requiresChestnyZnak')
    ..aE<ExpiryPolicy>(16, _omitFieldNames ? '' : 'expiryPolicy',
        enumValues: ExpiryPolicy.values)
    ..aE<FreezePolicy>(17, _omitFieldNames ? '' : 'freezePolicy',
        enumValues: FreezePolicy.values)
    ..aOS(18, _omitFieldNames ? '' : 'freezeNoteRu')
    ..aI(19, _omitFieldNames ? '' : 'shelfDaysFridge')
    ..aI(20, _omitFieldNames ? '' : 'shelfDaysPantry')
    ..aI(21, _omitFieldNames ? '' : 'shelfDaysFreezer')
    ..aI(22, _omitFieldNames ? '' : 'afterOpenHours')
    ..aOS(23, _omitFieldNames ? '' : 'iconKey')
    ..aE<StorageZone>(24, _omitFieldNames ? '' : 'defaultZone',
        enumValues: StorageZone.values)
    ..aOS(25, _omitFieldNames ? '' : 'source')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CatalogProduct clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CatalogProduct copyWith(void Function(CatalogProduct) updates) =>
      super.copyWith((message) => updates(message as CatalogProduct))
          as CatalogProduct;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CatalogProduct() / CatalogProduct.new instead')
  static CatalogProduct create() => CatalogProduct._();
  static $pb.GeneratedMessage $_createMessage() => CatalogProduct._();
  @$core.override
  CatalogProduct createEmptyInstance() => CatalogProduct._();
  @$core.pragma('dart2js:noInline')
  static CatalogProduct getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CatalogProduct>(
          CatalogProduct.create);
  static CatalogProduct? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get gtin => $_getSZ(1);
  @$pb.TagNumber(2)
  set gtin($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasGtin() => $_has(1);
  @$pb.TagNumber(2)
  void clearGtin() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get isWeighted => $_getBF(2);
  @$pb.TagNumber(3)
  set isWeighted($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIsWeighted() => $_has(2);
  @$pb.TagNumber(3)
  void clearIsWeighted() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get title => $_getSZ(3);
  @$pb.TagNumber(4)
  set title($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTitle() => $_has(3);
  @$pb.TagNumber(4)
  void clearTitle() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get variety => $_getSZ(4);
  @$pb.TagNumber(5)
  set variety($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasVariety() => $_has(4);
  @$pb.TagNumber(5)
  void clearVariety() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get brand => $_getSZ(5);
  @$pb.TagNumber(6)
  set brand($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBrand() => $_has(5);
  @$pb.TagNumber(6)
  void clearBrand() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get categoryId => $_getSZ(6);
  @$pb.TagNumber(7)
  set categoryId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCategoryId() => $_has(6);
  @$pb.TagNumber(7)
  void clearCategoryId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get categoryTitleRu => $_getSZ(7);
  @$pb.TagNumber(8)
  set categoryTitleRu($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCategoryTitleRu() => $_has(7);
  @$pb.TagNumber(8)
  void clearCategoryTitleRu() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get imageUrl => $_getSZ(8);
  @$pb.TagNumber(9)
  set imageUrl($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasImageUrl() => $_has(8);
  @$pb.TagNumber(9)
  void clearImageUrl() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.double get kcal100g => $_getN(9);
  @$pb.TagNumber(10)
  set kcal100g($core.double value) => $_setDouble(9, value);
  @$pb.TagNumber(10)
  $core.bool hasKcal100g() => $_has(9);
  @$pb.TagNumber(10)
  void clearKcal100g() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.double get proteins100g => $_getN(10);
  @$pb.TagNumber(11)
  set proteins100g($core.double value) => $_setDouble(10, value);
  @$pb.TagNumber(11)
  $core.bool hasProteins100g() => $_has(10);
  @$pb.TagNumber(11)
  void clearProteins100g() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.double get fats100g => $_getN(11);
  @$pb.TagNumber(12)
  set fats100g($core.double value) => $_setDouble(11, value);
  @$pb.TagNumber(12)
  $core.bool hasFats100g() => $_has(11);
  @$pb.TagNumber(12)
  void clearFats100g() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.double get carbs100g => $_getN(12);
  @$pb.TagNumber(13)
  set carbs100g($core.double value) => $_setDouble(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCarbs100g() => $_has(12);
  @$pb.TagNumber(13)
  void clearCarbs100g() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get nutriscore => $_getSZ(13);
  @$pb.TagNumber(14)
  set nutriscore($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasNutriscore() => $_has(13);
  @$pb.TagNumber(14)
  void clearNutriscore() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.bool get requiresChestnyZnak => $_getBF(14);
  @$pb.TagNumber(15)
  set requiresChestnyZnak($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasRequiresChestnyZnak() => $_has(14);
  @$pb.TagNumber(15)
  void clearRequiresChestnyZnak() => $_clearField(15);

  @$pb.TagNumber(16)
  ExpiryPolicy get expiryPolicy => $_getN(15);
  @$pb.TagNumber(16)
  set expiryPolicy(ExpiryPolicy value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasExpiryPolicy() => $_has(15);
  @$pb.TagNumber(16)
  void clearExpiryPolicy() => $_clearField(16);

  @$pb.TagNumber(17)
  FreezePolicy get freezePolicy => $_getN(16);
  @$pb.TagNumber(17)
  set freezePolicy(FreezePolicy value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasFreezePolicy() => $_has(16);
  @$pb.TagNumber(17)
  void clearFreezePolicy() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get freezeNoteRu => $_getSZ(17);
  @$pb.TagNumber(18)
  set freezeNoteRu($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasFreezeNoteRu() => $_has(17);
  @$pb.TagNumber(18)
  void clearFreezeNoteRu() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.int get shelfDaysFridge => $_getIZ(18);
  @$pb.TagNumber(19)
  set shelfDaysFridge($core.int value) => $_setSignedInt32(18, value);
  @$pb.TagNumber(19)
  $core.bool hasShelfDaysFridge() => $_has(18);
  @$pb.TagNumber(19)
  void clearShelfDaysFridge() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.int get shelfDaysPantry => $_getIZ(19);
  @$pb.TagNumber(20)
  set shelfDaysPantry($core.int value) => $_setSignedInt32(19, value);
  @$pb.TagNumber(20)
  $core.bool hasShelfDaysPantry() => $_has(19);
  @$pb.TagNumber(20)
  void clearShelfDaysPantry() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.int get shelfDaysFreezer => $_getIZ(20);
  @$pb.TagNumber(21)
  set shelfDaysFreezer($core.int value) => $_setSignedInt32(20, value);
  @$pb.TagNumber(21)
  $core.bool hasShelfDaysFreezer() => $_has(20);
  @$pb.TagNumber(21)
  void clearShelfDaysFreezer() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.int get afterOpenHours => $_getIZ(21);
  @$pb.TagNumber(22)
  set afterOpenHours($core.int value) => $_setSignedInt32(21, value);
  @$pb.TagNumber(22)
  $core.bool hasAfterOpenHours() => $_has(21);
  @$pb.TagNumber(22)
  void clearAfterOpenHours() => $_clearField(22);

  @$pb.TagNumber(23)
  $core.String get iconKey => $_getSZ(22);
  @$pb.TagNumber(23)
  set iconKey($core.String value) => $_setString(22, value);
  @$pb.TagNumber(23)
  $core.bool hasIconKey() => $_has(22);
  @$pb.TagNumber(23)
  void clearIconKey() => $_clearField(23);

  @$pb.TagNumber(24)
  StorageZone get defaultZone => $_getN(23);
  @$pb.TagNumber(24)
  set defaultZone(StorageZone value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasDefaultZone() => $_has(23);
  @$pb.TagNumber(24)
  void clearDefaultZone() => $_clearField(24);

  @$pb.TagNumber(25)
  $core.String get source => $_getSZ(24);
  @$pb.TagNumber(25)
  set source($core.String value) => $_setString(24, value);
  @$pb.TagNumber(25)
  $core.bool hasSource() => $_has(24);
  @$pb.TagNumber(25)
  void clearSource() => $_clearField(25);
}

class ResolveScanRequest extends $pb.GeneratedMessage {
  factory ResolveScanRequest({
    $core.String? rawCode,
    ScanCodeType? codeTypeHint,
    $core.String? expectedGtin,
  }) {
    final result = ResolveScanRequest._();
    if (rawCode != null) result.rawCode = rawCode;
    if (codeTypeHint != null) result.codeTypeHint = codeTypeHint;
    if (expectedGtin != null) result.expectedGtin = expectedGtin;
    return result;
  }

  ResolveScanRequest._();

  factory ResolveScanRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveScanRequest()..mergeFromBuffer(data, registry);
  factory ResolveScanRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveScanRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveScanRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ResolveScanRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'rawCode')
    ..aE<ScanCodeType>(2, _omitFieldNames ? '' : 'codeTypeHint',
        enumValues: ScanCodeType.values)
    ..aOS(3, _omitFieldNames ? '' : 'expectedGtin')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveScanRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveScanRequest copyWith(void Function(ResolveScanRequest) updates) =>
      super.copyWith((message) => updates(message as ResolveScanRequest))
          as ResolveScanRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ResolveScanRequest() / ResolveScanRequest.new instead')
  static ResolveScanRequest create() => ResolveScanRequest._();
  static $pb.GeneratedMessage $_createMessage() => ResolveScanRequest._();
  @$core.override
  ResolveScanRequest createEmptyInstance() => ResolveScanRequest._();
  @$core.pragma('dart2js:noInline')
  static ResolveScanRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolveScanRequest>(
          ResolveScanRequest.create);
  static ResolveScanRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get rawCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set rawCode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRawCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearRawCode() => $_clearField(1);

  @$pb.TagNumber(2)
  ScanCodeType get codeTypeHint => $_getN(1);
  @$pb.TagNumber(2)
  set codeTypeHint(ScanCodeType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasCodeTypeHint() => $_has(1);
  @$pb.TagNumber(2)
  void clearCodeTypeHint() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get expectedGtin => $_getSZ(2);
  @$pb.TagNumber(3)
  set expectedGtin($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExpectedGtin() => $_has(2);
  @$pb.TagNumber(3)
  void clearExpectedGtin() => $_clearField(3);
}

class ResolveScanResponse extends $pb.GeneratedMessage {
  factory ResolveScanResponse({
    ScanCodeType? detectedType,
    $core.bool? foundInCatalog,
    CatalogProduct? product,
    $core.bool? needsChestnyZnak,
    $core.bool? chestnyZnakVerified,
    $core.String? extractedGtin,
    $core.String? serialCode,
    $core.int? weightGrams,
    $core.String? weightedPluPrefix,
    $core.bool? needsManualExpiry,
    $fixnum.Int64? suggestedExpiresAtUnix,
    $core.String? expirySource,
    StorageZone? suggestedZone,
    $core.String? warningMessage,
  }) {
    final result = ResolveScanResponse._();
    if (detectedType != null) result.detectedType = detectedType;
    if (foundInCatalog != null) result.foundInCatalog = foundInCatalog;
    if (product != null) result.product = product;
    if (needsChestnyZnak != null) result.needsChestnyZnak = needsChestnyZnak;
    if (chestnyZnakVerified != null)
      result.chestnyZnakVerified = chestnyZnakVerified;
    if (extractedGtin != null) result.extractedGtin = extractedGtin;
    if (serialCode != null) result.serialCode = serialCode;
    if (weightGrams != null) result.weightGrams = weightGrams;
    if (weightedPluPrefix != null) result.weightedPluPrefix = weightedPluPrefix;
    if (needsManualExpiry != null) result.needsManualExpiry = needsManualExpiry;
    if (suggestedExpiresAtUnix != null)
      result.suggestedExpiresAtUnix = suggestedExpiresAtUnix;
    if (expirySource != null) result.expirySource = expirySource;
    if (suggestedZone != null) result.suggestedZone = suggestedZone;
    if (warningMessage != null) result.warningMessage = warningMessage;
    return result;
  }

  ResolveScanResponse._();

  factory ResolveScanResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveScanResponse()..mergeFromBuffer(data, registry);
  factory ResolveScanResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ResolveScanResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveScanResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ResolveScanResponse.create)
    ..aE<ScanCodeType>(1, _omitFieldNames ? '' : 'detectedType',
        enumValues: ScanCodeType.values)
    ..aOB(2, _omitFieldNames ? '' : 'foundInCatalog')
    ..aOM<CatalogProduct>(3, _omitFieldNames ? '' : 'product',
        subBuilder: CatalogProduct.create)
    ..aOB(4, _omitFieldNames ? '' : 'needsChestnyZnak')
    ..aOB(5, _omitFieldNames ? '' : 'chestnyZnakVerified')
    ..aOS(6, _omitFieldNames ? '' : 'extractedGtin')
    ..aOS(7, _omitFieldNames ? '' : 'serialCode')
    ..aI(8, _omitFieldNames ? '' : 'weightGrams')
    ..aOS(9, _omitFieldNames ? '' : 'weightedPluPrefix')
    ..aOB(10, _omitFieldNames ? '' : 'needsManualExpiry')
    ..aInt64(11, _omitFieldNames ? '' : 'suggestedExpiresAtUnix')
    ..aOS(12, _omitFieldNames ? '' : 'expirySource')
    ..aE<StorageZone>(13, _omitFieldNames ? '' : 'suggestedZone',
        enumValues: StorageZone.values)
    ..aOS(14, _omitFieldNames ? '' : 'warningMessage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveScanResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveScanResponse copyWith(void Function(ResolveScanResponse) updates) =>
      super.copyWith((message) => updates(message as ResolveScanResponse))
          as ResolveScanResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use ResolveScanResponse() / ResolveScanResponse.new instead')
  static ResolveScanResponse create() => ResolveScanResponse._();
  static $pb.GeneratedMessage $_createMessage() => ResolveScanResponse._();
  @$core.override
  ResolveScanResponse createEmptyInstance() => ResolveScanResponse._();
  @$core.pragma('dart2js:noInline')
  static ResolveScanResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolveScanResponse>(
          ResolveScanResponse.create);
  static ResolveScanResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ScanCodeType get detectedType => $_getN(0);
  @$pb.TagNumber(1)
  set detectedType(ScanCodeType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDetectedType() => $_has(0);
  @$pb.TagNumber(1)
  void clearDetectedType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get foundInCatalog => $_getBF(1);
  @$pb.TagNumber(2)
  set foundInCatalog($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFoundInCatalog() => $_has(1);
  @$pb.TagNumber(2)
  void clearFoundInCatalog() => $_clearField(2);

  @$pb.TagNumber(3)
  CatalogProduct get product => $_getN(2);
  @$pb.TagNumber(3)
  set product(CatalogProduct value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasProduct() => $_has(2);
  @$pb.TagNumber(3)
  void clearProduct() => $_clearField(3);
  @$pb.TagNumber(3)
  CatalogProduct ensureProduct() => $_ensure(2);

  /// Chestny Znak control
  @$pb.TagNumber(4)
  $core.bool get needsChestnyZnak => $_getBF(3);
  @$pb.TagNumber(4)
  set needsChestnyZnak($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasNeedsChestnyZnak() => $_has(3);
  @$pb.TagNumber(4)
  void clearNeedsChestnyZnak() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get chestnyZnakVerified => $_getBF(4);
  @$pb.TagNumber(5)
  set chestnyZnakVerified($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasChestnyZnakVerified() => $_has(4);
  @$pb.TagNumber(5)
  void clearChestnyZnakVerified() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get extractedGtin => $_getSZ(5);
  @$pb.TagNumber(6)
  set extractedGtin($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasExtractedGtin() => $_has(5);
  @$pb.TagNumber(6)
  void clearExtractedGtin() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get serialCode => $_getSZ(6);
  @$pb.TagNumber(7)
  set serialCode($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSerialCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearSerialCode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get weightGrams => $_getIZ(7);
  @$pb.TagNumber(8)
  set weightGrams($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasWeightGrams() => $_has(7);
  @$pb.TagNumber(8)
  void clearWeightGrams() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get weightedPluPrefix => $_getSZ(8);
  @$pb.TagNumber(9)
  set weightedPluPrefix($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasWeightedPluPrefix() => $_has(8);
  @$pb.TagNumber(9)
  void clearWeightedPluPrefix() => $_clearField(9);

  /// Expiry calculation
  @$pb.TagNumber(10)
  $core.bool get needsManualExpiry => $_getBF(9);
  @$pb.TagNumber(10)
  set needsManualExpiry($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasNeedsManualExpiry() => $_has(9);
  @$pb.TagNumber(10)
  void clearNeedsManualExpiry() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get suggestedExpiresAtUnix => $_getI64(10);
  @$pb.TagNumber(11)
  set suggestedExpiresAtUnix($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasSuggestedExpiresAtUnix() => $_has(10);
  @$pb.TagNumber(11)
  void clearSuggestedExpiresAtUnix() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get expirySource => $_getSZ(11);
  @$pb.TagNumber(12)
  set expirySource($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasExpirySource() => $_has(11);
  @$pb.TagNumber(12)
  void clearExpirySource() => $_clearField(12);

  @$pb.TagNumber(13)
  StorageZone get suggestedZone => $_getN(12);
  @$pb.TagNumber(13)
  set suggestedZone(StorageZone value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasSuggestedZone() => $_has(12);
  @$pb.TagNumber(13)
  void clearSuggestedZone() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get warningMessage => $_getSZ(13);
  @$pb.TagNumber(14)
  set warningMessage($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasWarningMessage() => $_has(13);
  @$pb.TagNumber(14)
  void clearWarningMessage() => $_clearField(14);
}

class BindWeightedCodeRequest extends $pb.GeneratedMessage {
  factory BindWeightedCodeRequest({
    $core.String? pluPrefix,
    $core.String? productId,
    $core.String? storeHint,
  }) {
    final result = BindWeightedCodeRequest._();
    if (pluPrefix != null) result.pluPrefix = pluPrefix;
    if (productId != null) result.productId = productId;
    if (storeHint != null) result.storeHint = storeHint;
    return result;
  }

  BindWeightedCodeRequest._();

  factory BindWeightedCodeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BindWeightedCodeRequest()..mergeFromBuffer(data, registry);
  factory BindWeightedCodeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BindWeightedCodeRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BindWeightedCodeRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: BindWeightedCodeRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'pluPrefix')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..aOS(3, _omitFieldNames ? '' : 'storeHint')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BindWeightedCodeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BindWeightedCodeRequest copyWith(
          void Function(BindWeightedCodeRequest) updates) =>
      super.copyWith((message) => updates(message as BindWeightedCodeRequest))
          as BindWeightedCodeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use BindWeightedCodeRequest() / BindWeightedCodeRequest.new instead')
  static BindWeightedCodeRequest create() => BindWeightedCodeRequest._();
  static $pb.GeneratedMessage $_createMessage() => BindWeightedCodeRequest._();
  @$core.override
  BindWeightedCodeRequest createEmptyInstance() => BindWeightedCodeRequest._();
  @$core.pragma('dart2js:noInline')
  static BindWeightedCodeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BindWeightedCodeRequest>(
          BindWeightedCodeRequest.create);
  static BindWeightedCodeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get pluPrefix => $_getSZ(0);
  @$pb.TagNumber(1)
  set pluPrefix($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPluPrefix() => $_has(0);
  @$pb.TagNumber(1)
  void clearPluPrefix() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get storeHint => $_getSZ(2);
  @$pb.TagNumber(3)
  set storeHint($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStoreHint() => $_has(2);
  @$pb.TagNumber(3)
  void clearStoreHint() => $_clearField(3);
}

class SearchCatalogRequest extends $pb.GeneratedMessage {
  factory SearchCatalogRequest({
    $core.String? query,
    $core.bool? weightedOnly,
    $core.int? limit,
  }) {
    final result = SearchCatalogRequest._();
    if (query != null) result.query = query;
    if (weightedOnly != null) result.weightedOnly = weightedOnly;
    if (limit != null) result.limit = limit;
    return result;
  }

  SearchCatalogRequest._();

  factory SearchCatalogRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchCatalogRequest()..mergeFromBuffer(data, registry);
  factory SearchCatalogRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchCatalogRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SearchCatalogRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: SearchCatalogRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..aOB(2, _omitFieldNames ? '' : 'weightedOnly')
    ..aI(3, _omitFieldNames ? '' : 'limit')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchCatalogRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchCatalogRequest copyWith(void Function(SearchCatalogRequest) updates) =>
      super.copyWith((message) => updates(message as SearchCatalogRequest))
          as SearchCatalogRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SearchCatalogRequest() / SearchCatalogRequest.new instead')
  static SearchCatalogRequest create() => SearchCatalogRequest._();
  static $pb.GeneratedMessage $_createMessage() => SearchCatalogRequest._();
  @$core.override
  SearchCatalogRequest createEmptyInstance() => SearchCatalogRequest._();
  @$core.pragma('dart2js:noInline')
  static SearchCatalogRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SearchCatalogRequest>(
          SearchCatalogRequest.create);
  static SearchCatalogRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$pb.TagNumber(1)
  set query($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuery() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get weightedOnly => $_getBF(1);
  @$pb.TagNumber(2)
  set weightedOnly($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWeightedOnly() => $_has(1);
  @$pb.TagNumber(2)
  void clearWeightedOnly() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get limit => $_getIZ(2);
  @$pb.TagNumber(3)
  set limit($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLimit() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimit() => $_clearField(3);
}

class SearchCatalogResponse extends $pb.GeneratedMessage {
  factory SearchCatalogResponse({
    $core.Iterable<CatalogProduct>? products,
  }) {
    final result = SearchCatalogResponse._();
    if (products != null) result.products.addAll(products);
    return result;
  }

  SearchCatalogResponse._();

  factory SearchCatalogResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchCatalogResponse()..mergeFromBuffer(data, registry);
  factory SearchCatalogResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SearchCatalogResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SearchCatalogResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: SearchCatalogResponse.create)
    ..pPM<CatalogProduct>(1, _omitFieldNames ? '' : 'products',
        subBuilder: CatalogProduct.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchCatalogResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SearchCatalogResponse copyWith(
          void Function(SearchCatalogResponse) updates) =>
      super.copyWith((message) => updates(message as SearchCatalogResponse))
          as SearchCatalogResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SearchCatalogResponse() / SearchCatalogResponse.new instead')
  static SearchCatalogResponse create() => SearchCatalogResponse._();
  static $pb.GeneratedMessage $_createMessage() => SearchCatalogResponse._();
  @$core.override
  SearchCatalogResponse createEmptyInstance() => SearchCatalogResponse._();
  @$core.pragma('dart2js:noInline')
  static SearchCatalogResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SearchCatalogResponse>(
          SearchCatalogResponse.create);
  static SearchCatalogResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<CatalogProduct> get products => $_getList(0);
}

class UpsertCatalogProductRequest extends $pb.GeneratedMessage {
  factory UpsertCatalogProductRequest({
    $core.String? gtin,
    $core.bool? isWeighted,
    $core.String? title,
    $core.String? variety,
    $core.String? brand,
    $core.String? categoryId,
    $core.int? customAfterOpenHours,
    $core.double? kcal100g,
    $core.double? proteins100g,
    $core.double? fats100g,
    $core.double? carbs100g,
    $core.String? id,
  }) {
    final result = UpsertCatalogProductRequest._();
    if (gtin != null) result.gtin = gtin;
    if (isWeighted != null) result.isWeighted = isWeighted;
    if (title != null) result.title = title;
    if (variety != null) result.variety = variety;
    if (brand != null) result.brand = brand;
    if (categoryId != null) result.categoryId = categoryId;
    if (customAfterOpenHours != null)
      result.customAfterOpenHours = customAfterOpenHours;
    if (kcal100g != null) result.kcal100g = kcal100g;
    if (proteins100g != null) result.proteins100g = proteins100g;
    if (fats100g != null) result.fats100g = fats100g;
    if (carbs100g != null) result.carbs100g = carbs100g;
    if (id != null) result.id = id;
    return result;
  }

  UpsertCatalogProductRequest._();

  factory UpsertCatalogProductRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertCatalogProductRequest()..mergeFromBuffer(data, registry);
  factory UpsertCatalogProductRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertCatalogProductRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertCatalogProductRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: UpsertCatalogProductRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'gtin')
    ..aOB(2, _omitFieldNames ? '' : 'isWeighted')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'variety')
    ..aOS(5, _omitFieldNames ? '' : 'brand')
    ..aOS(6, _omitFieldNames ? '' : 'categoryId')
    ..aI(7, _omitFieldNames ? '' : 'customAfterOpenHours')
    ..aD(8, _omitFieldNames ? '' : 'kcal100g', protoName: 'kcal_100g')
    ..aD(9, _omitFieldNames ? '' : 'proteins100g', protoName: 'proteins_100g')
    ..aD(10, _omitFieldNames ? '' : 'fats100g', protoName: 'fats_100g')
    ..aD(11, _omitFieldNames ? '' : 'carbs100g', protoName: 'carbs_100g')
    ..aOS(12, _omitFieldNames ? '' : 'id')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertCatalogProductRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertCatalogProductRequest copyWith(
          void Function(UpsertCatalogProductRequest) updates) =>
      super.copyWith(
              (message) => updates(message as UpsertCatalogProductRequest))
          as UpsertCatalogProductRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertCatalogProductRequest() / UpsertCatalogProductRequest.new instead')
  static UpsertCatalogProductRequest create() =>
      UpsertCatalogProductRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertCatalogProductRequest._();
  @$core.override
  UpsertCatalogProductRequest createEmptyInstance() =>
      UpsertCatalogProductRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertCatalogProductRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertCatalogProductRequest>(
          UpsertCatalogProductRequest.create);
  static UpsertCatalogProductRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get gtin => $_getSZ(0);
  @$pb.TagNumber(1)
  set gtin($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGtin() => $_has(0);
  @$pb.TagNumber(1)
  void clearGtin() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isWeighted => $_getBF(1);
  @$pb.TagNumber(2)
  set isWeighted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsWeighted() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsWeighted() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get variety => $_getSZ(3);
  @$pb.TagNumber(4)
  set variety($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVariety() => $_has(3);
  @$pb.TagNumber(4)
  void clearVariety() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get brand => $_getSZ(4);
  @$pb.TagNumber(5)
  set brand($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBrand() => $_has(4);
  @$pb.TagNumber(5)
  void clearBrand() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get categoryId => $_getSZ(5);
  @$pb.TagNumber(6)
  set categoryId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCategoryId() => $_has(5);
  @$pb.TagNumber(6)
  void clearCategoryId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get customAfterOpenHours => $_getIZ(6);
  @$pb.TagNumber(7)
  set customAfterOpenHours($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCustomAfterOpenHours() => $_has(6);
  @$pb.TagNumber(7)
  void clearCustomAfterOpenHours() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.double get kcal100g => $_getN(7);
  @$pb.TagNumber(8)
  set kcal100g($core.double value) => $_setDouble(7, value);
  @$pb.TagNumber(8)
  $core.bool hasKcal100g() => $_has(7);
  @$pb.TagNumber(8)
  void clearKcal100g() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.double get proteins100g => $_getN(8);
  @$pb.TagNumber(9)
  set proteins100g($core.double value) => $_setDouble(8, value);
  @$pb.TagNumber(9)
  $core.bool hasProteins100g() => $_has(8);
  @$pb.TagNumber(9)
  void clearProteins100g() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.double get fats100g => $_getN(9);
  @$pb.TagNumber(10)
  set fats100g($core.double value) => $_setDouble(9, value);
  @$pb.TagNumber(10)
  $core.bool hasFats100g() => $_has(9);
  @$pb.TagNumber(10)
  void clearFats100g() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.double get carbs100g => $_getN(10);
  @$pb.TagNumber(11)
  set carbs100g($core.double value) => $_setDouble(10, value);
  @$pb.TagNumber(11)
  $core.bool hasCarbs100g() => $_has(10);
  @$pb.TagNumber(11)
  void clearCarbs100g() => $_clearField(11);

  /// When present, rename the existing product without changing its identity.
  @$pb.TagNumber(12)
  $core.String get id => $_getSZ(11);
  @$pb.TagNumber(12)
  set id($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasId() => $_has(11);
  @$pb.TagNumber(12)
  void clearId() => $_clearField(12);
}

class ListCategoriesRequest extends $pb.GeneratedMessage {
  factory ListCategoriesRequest() => ListCategoriesRequest._();

  ListCategoriesRequest._();

  factory ListCategoriesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCategoriesRequest()..mergeFromBuffer(data, registry);
  factory ListCategoriesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCategoriesRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCategoriesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ListCategoriesRequest.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCategoriesRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCategoriesRequest copyWith(
          void Function(ListCategoriesRequest) updates) =>
      super.copyWith((message) => updates(message as ListCategoriesRequest))
          as ListCategoriesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListCategoriesRequest() / ListCategoriesRequest.new instead')
  static ListCategoriesRequest create() => ListCategoriesRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListCategoriesRequest._();
  @$core.override
  ListCategoriesRequest createEmptyInstance() => ListCategoriesRequest._();
  @$core.pragma('dart2js:noInline')
  static ListCategoriesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCategoriesRequest>(
          ListCategoriesRequest.create);
  static ListCategoriesRequest? _defaultInstance;
}

class ListCategoriesResponse extends $pb.GeneratedMessage {
  factory ListCategoriesResponse({
    $core.Iterable<Category>? categories,
  }) {
    final result = ListCategoriesResponse._();
    if (categories != null) result.categories.addAll(categories);
    return result;
  }

  ListCategoriesResponse._();

  factory ListCategoriesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCategoriesResponse()..mergeFromBuffer(data, registry);
  factory ListCategoriesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListCategoriesResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCategoriesResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ListCategoriesResponse.create)
    ..pPM<Category>(1, _omitFieldNames ? '' : 'categories',
        subBuilder: Category.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCategoriesResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCategoriesResponse copyWith(
          void Function(ListCategoriesResponse) updates) =>
      super.copyWith((message) => updates(message as ListCategoriesResponse))
          as ListCategoriesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListCategoriesResponse() / ListCategoriesResponse.new instead')
  static ListCategoriesResponse create() => ListCategoriesResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListCategoriesResponse._();
  @$core.override
  ListCategoriesResponse createEmptyInstance() => ListCategoriesResponse._();
  @$core.pragma('dart2js:noInline')
  static ListCategoriesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCategoriesResponse>(
          ListCategoriesResponse.create);
  static ListCategoriesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Category> get categories => $_getList(0);
}

class InventoryUnit extends $pb.GeneratedMessage {
  factory InventoryUnit({
    $core.String? id,
    $core.String? productId,
    CatalogProduct? product,
    StorageZone? storageZone,
    $core.int? weightGrams,
    $core.String? quantityLabel,
    $core.String? serialCode,
    $core.bool? hasChestnyZnak,
    $fixnum.Int64? addedAtUnix,
    $fixnum.Int64? sealedExpiresAtUnix,
    $core.bool? isOpened,
    $fixnum.Int64? openedAtUnix,
    $core.int? afterOpenHours,
    $fixnum.Int64? effectiveExpiresAtUnix,
    UnitStatus? status,
    $fixnum.Int64? closedAtUnix,
    $fixnum.Int64? updatedAtUnix,
    DataScope? scope,
  }) {
    final result = InventoryUnit._();
    if (id != null) result.id = id;
    if (productId != null) result.productId = productId;
    if (product != null) result.product = product;
    if (storageZone != null) result.storageZone = storageZone;
    if (weightGrams != null) result.weightGrams = weightGrams;
    if (quantityLabel != null) result.quantityLabel = quantityLabel;
    if (serialCode != null) result.serialCode = serialCode;
    if (hasChestnyZnak != null) result.hasChestnyZnak = hasChestnyZnak;
    if (addedAtUnix != null) result.addedAtUnix = addedAtUnix;
    if (sealedExpiresAtUnix != null)
      result.sealedExpiresAtUnix = sealedExpiresAtUnix;
    if (isOpened != null) result.isOpened = isOpened;
    if (openedAtUnix != null) result.openedAtUnix = openedAtUnix;
    if (afterOpenHours != null) result.afterOpenHours = afterOpenHours;
    if (effectiveExpiresAtUnix != null)
      result.effectiveExpiresAtUnix = effectiveExpiresAtUnix;
    if (status != null) result.status = status;
    if (closedAtUnix != null) result.closedAtUnix = closedAtUnix;
    if (updatedAtUnix != null) result.updatedAtUnix = updatedAtUnix;
    if (scope != null) result.scope = scope;
    return result;
  }

  InventoryUnit._();

  factory InventoryUnit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InventoryUnit()..mergeFromBuffer(data, registry);
  factory InventoryUnit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InventoryUnit()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InventoryUnit',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: InventoryUnit.create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..aOM<CatalogProduct>(3, _omitFieldNames ? '' : 'product',
        subBuilder: CatalogProduct.create)
    ..aE<StorageZone>(4, _omitFieldNames ? '' : 'storageZone',
        enumValues: StorageZone.values)
    ..aI(5, _omitFieldNames ? '' : 'weightGrams')
    ..aOS(6, _omitFieldNames ? '' : 'quantityLabel')
    ..aOS(7, _omitFieldNames ? '' : 'serialCode')
    ..aOB(8, _omitFieldNames ? '' : 'hasChestnyZnak')
    ..aInt64(9, _omitFieldNames ? '' : 'addedAtUnix')
    ..aInt64(10, _omitFieldNames ? '' : 'sealedExpiresAtUnix')
    ..aOB(11, _omitFieldNames ? '' : 'isOpened')
    ..aInt64(12, _omitFieldNames ? '' : 'openedAtUnix')
    ..aI(13, _omitFieldNames ? '' : 'afterOpenHours')
    ..aInt64(14, _omitFieldNames ? '' : 'effectiveExpiresAtUnix')
    ..aE<UnitStatus>(15, _omitFieldNames ? '' : 'status',
        enumValues: UnitStatus.values)
    ..aInt64(16, _omitFieldNames ? '' : 'closedAtUnix')
    ..aInt64(17, _omitFieldNames ? '' : 'updatedAtUnix')
    ..aOM<DataScope>(18, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryUnit clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InventoryUnit copyWith(void Function(InventoryUnit) updates) =>
      super.copyWith((message) => updates(message as InventoryUnit))
          as InventoryUnit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use InventoryUnit() / InventoryUnit.new instead')
  static InventoryUnit create() => InventoryUnit._();
  static $pb.GeneratedMessage $_createMessage() => InventoryUnit._();
  @$core.override
  InventoryUnit createEmptyInstance() => InventoryUnit._();
  @$core.pragma('dart2js:noInline')
  static InventoryUnit getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<InventoryUnit>(
          InventoryUnit.create);
  static InventoryUnit? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => $_clearField(2);

  @$pb.TagNumber(3)
  CatalogProduct get product => $_getN(2);
  @$pb.TagNumber(3)
  set product(CatalogProduct value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasProduct() => $_has(2);
  @$pb.TagNumber(3)
  void clearProduct() => $_clearField(3);
  @$pb.TagNumber(3)
  CatalogProduct ensureProduct() => $_ensure(2);

  @$pb.TagNumber(4)
  StorageZone get storageZone => $_getN(3);
  @$pb.TagNumber(4)
  set storageZone(StorageZone value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStorageZone() => $_has(3);
  @$pb.TagNumber(4)
  void clearStorageZone() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get weightGrams => $_getIZ(4);
  @$pb.TagNumber(5)
  set weightGrams($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWeightGrams() => $_has(4);
  @$pb.TagNumber(5)
  void clearWeightGrams() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get quantityLabel => $_getSZ(5);
  @$pb.TagNumber(6)
  set quantityLabel($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasQuantityLabel() => $_has(5);
  @$pb.TagNumber(6)
  void clearQuantityLabel() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get serialCode => $_getSZ(6);
  @$pb.TagNumber(7)
  set serialCode($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSerialCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearSerialCode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get hasChestnyZnak => $_getBF(7);
  @$pb.TagNumber(8)
  set hasChestnyZnak($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasHasChestnyZnak() => $_has(7);
  @$pb.TagNumber(8)
  void clearHasChestnyZnak() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get addedAtUnix => $_getI64(8);
  @$pb.TagNumber(9)
  set addedAtUnix($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAddedAtUnix() => $_has(8);
  @$pb.TagNumber(9)
  void clearAddedAtUnix() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get sealedExpiresAtUnix => $_getI64(9);
  @$pb.TagNumber(10)
  set sealedExpiresAtUnix($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSealedExpiresAtUnix() => $_has(9);
  @$pb.TagNumber(10)
  void clearSealedExpiresAtUnix() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get isOpened => $_getBF(10);
  @$pb.TagNumber(11)
  set isOpened($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasIsOpened() => $_has(10);
  @$pb.TagNumber(11)
  void clearIsOpened() => $_clearField(11);

  @$pb.TagNumber(12)
  $fixnum.Int64 get openedAtUnix => $_getI64(11);
  @$pb.TagNumber(12)
  set openedAtUnix($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasOpenedAtUnix() => $_has(11);
  @$pb.TagNumber(12)
  void clearOpenedAtUnix() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get afterOpenHours => $_getIZ(12);
  @$pb.TagNumber(13)
  set afterOpenHours($core.int value) => $_setSignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasAfterOpenHours() => $_has(12);
  @$pb.TagNumber(13)
  void clearAfterOpenHours() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get effectiveExpiresAtUnix => $_getI64(13);
  @$pb.TagNumber(14)
  set effectiveExpiresAtUnix($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasEffectiveExpiresAtUnix() => $_has(13);
  @$pb.TagNumber(14)
  void clearEffectiveExpiresAtUnix() => $_clearField(14);

  @$pb.TagNumber(15)
  UnitStatus get status => $_getN(14);
  @$pb.TagNumber(15)
  set status(UnitStatus value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasStatus() => $_has(14);
  @$pb.TagNumber(15)
  void clearStatus() => $_clearField(15);

  @$pb.TagNumber(16)
  $fixnum.Int64 get closedAtUnix => $_getI64(15);
  @$pb.TagNumber(16)
  set closedAtUnix($fixnum.Int64 value) => $_setInt64(15, value);
  @$pb.TagNumber(16)
  $core.bool hasClosedAtUnix() => $_has(15);
  @$pb.TagNumber(16)
  void clearClosedAtUnix() => $_clearField(16);

  @$pb.TagNumber(17)
  $fixnum.Int64 get updatedAtUnix => $_getI64(16);
  @$pb.TagNumber(17)
  set updatedAtUnix($fixnum.Int64 value) => $_setInt64(16, value);
  @$pb.TagNumber(17)
  $core.bool hasUpdatedAtUnix() => $_has(16);
  @$pb.TagNumber(17)
  void clearUpdatedAtUnix() => $_clearField(17);

  @$pb.TagNumber(18)
  DataScope get scope => $_getN(17);
  @$pb.TagNumber(18)
  set scope(DataScope value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasScope() => $_has(17);
  @$pb.TagNumber(18)
  void clearScope() => $_clearField(18);
  @$pb.TagNumber(18)
  DataScope ensureScope() => $_ensure(17);
}

class AddUnitInput extends $pb.GeneratedMessage {
  factory AddUnitInput({
    $core.String? clientUnitId,
    $core.String? productId,
    StorageZone? storageZone,
    $core.int? weightGrams,
    $core.String? quantityLabel,
    $core.String? serialCode,
    $core.bool? hasChestnyZnak,
    $fixnum.Int64? sealedExpiresAtUnix,
    $core.int? afterOpenHours,
  }) {
    final result = AddUnitInput._();
    if (clientUnitId != null) result.clientUnitId = clientUnitId;
    if (productId != null) result.productId = productId;
    if (storageZone != null) result.storageZone = storageZone;
    if (weightGrams != null) result.weightGrams = weightGrams;
    if (quantityLabel != null) result.quantityLabel = quantityLabel;
    if (serialCode != null) result.serialCode = serialCode;
    if (hasChestnyZnak != null) result.hasChestnyZnak = hasChestnyZnak;
    if (sealedExpiresAtUnix != null)
      result.sealedExpiresAtUnix = sealedExpiresAtUnix;
    if (afterOpenHours != null) result.afterOpenHours = afterOpenHours;
    return result;
  }

  AddUnitInput._();

  factory AddUnitInput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddUnitInput()..mergeFromBuffer(data, registry);
  factory AddUnitInput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddUnitInput()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddUnitInput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: AddUnitInput.create)
    ..aOS(1, _omitFieldNames ? '' : 'clientUnitId')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..aE<StorageZone>(3, _omitFieldNames ? '' : 'storageZone',
        enumValues: StorageZone.values)
    ..aI(4, _omitFieldNames ? '' : 'weightGrams')
    ..aOS(5, _omitFieldNames ? '' : 'quantityLabel')
    ..aOS(6, _omitFieldNames ? '' : 'serialCode')
    ..aOB(7, _omitFieldNames ? '' : 'hasChestnyZnak')
    ..aInt64(8, _omitFieldNames ? '' : 'sealedExpiresAtUnix')
    ..aI(9, _omitFieldNames ? '' : 'afterOpenHours')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddUnitInput clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddUnitInput copyWith(void Function(AddUnitInput) updates) =>
      super.copyWith((message) => updates(message as AddUnitInput))
          as AddUnitInput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddUnitInput() / AddUnitInput.new instead')
  static AddUnitInput create() => AddUnitInput._();
  static $pb.GeneratedMessage $_createMessage() => AddUnitInput._();
  @$core.override
  AddUnitInput createEmptyInstance() => AddUnitInput._();
  @$core.pragma('dart2js:noInline')
  static AddUnitInput getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AddUnitInput>(
          AddUnitInput.create);
  static AddUnitInput? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get clientUnitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set clientUnitId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClientUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClientUnitId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => $_clearField(2);

  @$pb.TagNumber(3)
  StorageZone get storageZone => $_getN(2);
  @$pb.TagNumber(3)
  set storageZone(StorageZone value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasStorageZone() => $_has(2);
  @$pb.TagNumber(3)
  void clearStorageZone() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get weightGrams => $_getIZ(3);
  @$pb.TagNumber(4)
  set weightGrams($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWeightGrams() => $_has(3);
  @$pb.TagNumber(4)
  void clearWeightGrams() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get quantityLabel => $_getSZ(4);
  @$pb.TagNumber(5)
  set quantityLabel($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasQuantityLabel() => $_has(4);
  @$pb.TagNumber(5)
  void clearQuantityLabel() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get serialCode => $_getSZ(5);
  @$pb.TagNumber(6)
  set serialCode($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSerialCode() => $_has(5);
  @$pb.TagNumber(6)
  void clearSerialCode() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get hasChestnyZnak => $_getBF(6);
  @$pb.TagNumber(7)
  set hasChestnyZnak($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasHasChestnyZnak() => $_has(6);
  @$pb.TagNumber(7)
  void clearHasChestnyZnak() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get sealedExpiresAtUnix => $_getI64(7);
  @$pb.TagNumber(8)
  set sealedExpiresAtUnix($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSealedExpiresAtUnix() => $_has(7);
  @$pb.TagNumber(8)
  void clearSealedExpiresAtUnix() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get afterOpenHours => $_getIZ(8);
  @$pb.TagNumber(9)
  set afterOpenHours($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAfterOpenHours() => $_has(8);
  @$pb.TagNumber(9)
  void clearAfterOpenHours() => $_clearField(9);
}

class AddUnitsRequest extends $pb.GeneratedMessage {
  factory AddUnitsRequest({
    $core.Iterable<AddUnitInput>? units,
    DataScope? scope,
  }) {
    final result = AddUnitsRequest._();
    if (units != null) result.units.addAll(units);
    if (scope != null) result.scope = scope;
    return result;
  }

  AddUnitsRequest._();

  factory AddUnitsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddUnitsRequest()..mergeFromBuffer(data, registry);
  factory AddUnitsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddUnitsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddUnitsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: AddUnitsRequest.create)
    ..pPM<AddUnitInput>(1, _omitFieldNames ? '' : 'units',
        subBuilder: AddUnitInput.create)
    ..aOM<DataScope>(2, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddUnitsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddUnitsRequest copyWith(void Function(AddUnitsRequest) updates) =>
      super.copyWith((message) => updates(message as AddUnitsRequest))
          as AddUnitsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddUnitsRequest() / AddUnitsRequest.new instead')
  static AddUnitsRequest create() => AddUnitsRequest._();
  static $pb.GeneratedMessage $_createMessage() => AddUnitsRequest._();
  @$core.override
  AddUnitsRequest createEmptyInstance() => AddUnitsRequest._();
  @$core.pragma('dart2js:noInline')
  static AddUnitsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AddUnitsRequest>(
          AddUnitsRequest.create);
  static AddUnitsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AddUnitInput> get units => $_getList(0);

  @$pb.TagNumber(2)
  DataScope get scope => $_getN(1);
  @$pb.TagNumber(2)
  set scope(DataScope value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);
  @$pb.TagNumber(2)
  DataScope ensureScope() => $_ensure(1);
}

class AddUnitsResponse extends $pb.GeneratedMessage {
  factory AddUnitsResponse({
    $core.Iterable<InventoryUnit>? units,
    DataScope? scope,
  }) {
    final result = AddUnitsResponse._();
    if (units != null) result.units.addAll(units);
    if (scope != null) result.scope = scope;
    return result;
  }

  AddUnitsResponse._();

  factory AddUnitsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddUnitsResponse()..mergeFromBuffer(data, registry);
  factory AddUnitsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddUnitsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddUnitsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: AddUnitsResponse.create)
    ..pPM<InventoryUnit>(1, _omitFieldNames ? '' : 'units',
        subBuilder: InventoryUnit.create)
    ..aOM<DataScope>(2, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddUnitsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddUnitsResponse copyWith(void Function(AddUnitsResponse) updates) =>
      super.copyWith((message) => updates(message as AddUnitsResponse))
          as AddUnitsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddUnitsResponse() / AddUnitsResponse.new instead')
  static AddUnitsResponse create() => AddUnitsResponse._();
  static $pb.GeneratedMessage $_createMessage() => AddUnitsResponse._();
  @$core.override
  AddUnitsResponse createEmptyInstance() => AddUnitsResponse._();
  @$core.pragma('dart2js:noInline')
  static AddUnitsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AddUnitsResponse>(
          AddUnitsResponse.create);
  static AddUnitsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<InventoryUnit> get units => $_getList(0);

  @$pb.TagNumber(2)
  DataScope get scope => $_getN(1);
  @$pb.TagNumber(2)
  set scope(DataScope value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);
  @$pb.TagNumber(2)
  DataScope ensureScope() => $_ensure(1);
}

class ListUnitsRequest extends $pb.GeneratedMessage {
  factory ListUnitsRequest({
    StorageZone? zoneFilter,
    $core.bool? includeClosed,
    DataScope? scope,
  }) {
    final result = ListUnitsRequest._();
    if (zoneFilter != null) result.zoneFilter = zoneFilter;
    if (includeClosed != null) result.includeClosed = includeClosed;
    if (scope != null) result.scope = scope;
    return result;
  }

  ListUnitsRequest._();

  factory ListUnitsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUnitsRequest()..mergeFromBuffer(data, registry);
  factory ListUnitsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUnitsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListUnitsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ListUnitsRequest.create)
    ..aE<StorageZone>(1, _omitFieldNames ? '' : 'zoneFilter',
        enumValues: StorageZone.values)
    ..aOB(2, _omitFieldNames ? '' : 'includeClosed')
    ..aOM<DataScope>(3, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUnitsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUnitsRequest copyWith(void Function(ListUnitsRequest) updates) =>
      super.copyWith((message) => updates(message as ListUnitsRequest))
          as ListUnitsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListUnitsRequest() / ListUnitsRequest.new instead')
  static ListUnitsRequest create() => ListUnitsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListUnitsRequest._();
  @$core.override
  ListUnitsRequest createEmptyInstance() => ListUnitsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListUnitsRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListUnitsRequest>(
          ListUnitsRequest.create);
  static ListUnitsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  StorageZone get zoneFilter => $_getN(0);
  @$pb.TagNumber(1)
  set zoneFilter(StorageZone value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasZoneFilter() => $_has(0);
  @$pb.TagNumber(1)
  void clearZoneFilter() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeClosed => $_getBF(1);
  @$pb.TagNumber(2)
  set includeClosed($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeClosed() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeClosed() => $_clearField(2);

  @$pb.TagNumber(3)
  DataScope get scope => $_getN(2);
  @$pb.TagNumber(3)
  set scope(DataScope value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasScope() => $_has(2);
  @$pb.TagNumber(3)
  void clearScope() => $_clearField(3);
  @$pb.TagNumber(3)
  DataScope ensureScope() => $_ensure(2);
}

class ListUnitsResponse extends $pb.GeneratedMessage {
  factory ListUnitsResponse({
    $core.Iterable<InventoryUnit>? units,
    $fixnum.Int64? serverTimeUnix,
    DataScope? scope,
  }) {
    final result = ListUnitsResponse._();
    if (units != null) result.units.addAll(units);
    if (serverTimeUnix != null) result.serverTimeUnix = serverTimeUnix;
    if (scope != null) result.scope = scope;
    return result;
  }

  ListUnitsResponse._();

  factory ListUnitsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUnitsResponse()..mergeFromBuffer(data, registry);
  factory ListUnitsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListUnitsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListUnitsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ListUnitsResponse.create)
    ..pPM<InventoryUnit>(1, _omitFieldNames ? '' : 'units',
        subBuilder: InventoryUnit.create)
    ..aInt64(2, _omitFieldNames ? '' : 'serverTimeUnix')
    ..aOM<DataScope>(3, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUnitsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUnitsResponse copyWith(void Function(ListUnitsResponse) updates) =>
      super.copyWith((message) => updates(message as ListUnitsResponse))
          as ListUnitsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ListUnitsResponse() / ListUnitsResponse.new instead')
  static ListUnitsResponse create() => ListUnitsResponse._();
  static $pb.GeneratedMessage $_createMessage() => ListUnitsResponse._();
  @$core.override
  ListUnitsResponse createEmptyInstance() => ListUnitsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListUnitsResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListUnitsResponse>(
          ListUnitsResponse.create);
  static ListUnitsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<InventoryUnit> get units => $_getList(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get serverTimeUnix => $_getI64(1);
  @$pb.TagNumber(2)
  set serverTimeUnix($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasServerTimeUnix() => $_has(1);
  @$pb.TagNumber(2)
  void clearServerTimeUnix() => $_clearField(2);

  @$pb.TagNumber(3)
  DataScope get scope => $_getN(2);
  @$pb.TagNumber(3)
  set scope(DataScope value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasScope() => $_has(2);
  @$pb.TagNumber(3)
  void clearScope() => $_clearField(3);
  @$pb.TagNumber(3)
  DataScope ensureScope() => $_ensure(2);
}

class OpenUnitRequest extends $pb.GeneratedMessage {
  factory OpenUnitRequest({
    $core.String? unitId,
    $core.String? productId,
    StorageZone? storageZone,
    $core.int? overrideAfterOpenHours,
    DataScope? scope,
  }) {
    final result = OpenUnitRequest._();
    if (unitId != null) result.unitId = unitId;
    if (productId != null) result.productId = productId;
    if (storageZone != null) result.storageZone = storageZone;
    if (overrideAfterOpenHours != null)
      result.overrideAfterOpenHours = overrideAfterOpenHours;
    if (scope != null) result.scope = scope;
    return result;
  }

  OpenUnitRequest._();

  factory OpenUnitRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OpenUnitRequest()..mergeFromBuffer(data, registry);
  factory OpenUnitRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OpenUnitRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OpenUnitRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: OpenUnitRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..aE<StorageZone>(3, _omitFieldNames ? '' : 'storageZone',
        enumValues: StorageZone.values)
    ..aI(4, _omitFieldNames ? '' : 'overrideAfterOpenHours')
    ..aOM<DataScope>(5, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OpenUnitRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OpenUnitRequest copyWith(void Function(OpenUnitRequest) updates) =>
      super.copyWith((message) => updates(message as OpenUnitRequest))
          as OpenUnitRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use OpenUnitRequest() / OpenUnitRequest.new instead')
  static OpenUnitRequest create() => OpenUnitRequest._();
  static $pb.GeneratedMessage $_createMessage() => OpenUnitRequest._();
  @$core.override
  OpenUnitRequest createEmptyInstance() => OpenUnitRequest._();
  @$core.pragma('dart2js:noInline')
  static OpenUnitRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OpenUnitRequest>(
          OpenUnitRequest.create);
  static OpenUnitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => $_clearField(2);

  @$pb.TagNumber(3)
  StorageZone get storageZone => $_getN(2);
  @$pb.TagNumber(3)
  set storageZone(StorageZone value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasStorageZone() => $_has(2);
  @$pb.TagNumber(3)
  void clearStorageZone() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get overrideAfterOpenHours => $_getIZ(3);
  @$pb.TagNumber(4)
  set overrideAfterOpenHours($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOverrideAfterOpenHours() => $_has(3);
  @$pb.TagNumber(4)
  void clearOverrideAfterOpenHours() => $_clearField(4);

  @$pb.TagNumber(5)
  DataScope get scope => $_getN(4);
  @$pb.TagNumber(5)
  set scope(DataScope value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasScope() => $_has(4);
  @$pb.TagNumber(5)
  void clearScope() => $_clearField(5);
  @$pb.TagNumber(5)
  DataScope ensureScope() => $_ensure(4);
}

class UnopenUnitRequest extends $pb.GeneratedMessage {
  factory UnopenUnitRequest({
    $core.String? unitId,
    DataScope? scope,
  }) {
    final result = UnopenUnitRequest._();
    if (unitId != null) result.unitId = unitId;
    if (scope != null) result.scope = scope;
    return result;
  }

  UnopenUnitRequest._();

  factory UnopenUnitRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnopenUnitRequest()..mergeFromBuffer(data, registry);
  factory UnopenUnitRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UnopenUnitRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnopenUnitRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: UnopenUnitRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..aOM<DataScope>(2, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnopenUnitRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnopenUnitRequest copyWith(void Function(UnopenUnitRequest) updates) =>
      super.copyWith((message) => updates(message as UnopenUnitRequest))
          as UnopenUnitRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UnopenUnitRequest() / UnopenUnitRequest.new instead')
  static UnopenUnitRequest create() => UnopenUnitRequest._();
  static $pb.GeneratedMessage $_createMessage() => UnopenUnitRequest._();
  @$core.override
  UnopenUnitRequest createEmptyInstance() => UnopenUnitRequest._();
  @$core.pragma('dart2js:noInline')
  static UnopenUnitRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UnopenUnitRequest>(
          UnopenUnitRequest.create);
  static UnopenUnitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => $_clearField(1);

  @$pb.TagNumber(2)
  DataScope get scope => $_getN(1);
  @$pb.TagNumber(2)
  set scope(DataScope value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);
  @$pb.TagNumber(2)
  DataScope ensureScope() => $_ensure(1);
}

class CompleteUnitRequest extends $pb.GeneratedMessage {
  factory CompleteUnitRequest({
    $core.String? unitId,
    $core.String? productId,
    StorageZone? storageZone,
    UnitStatus? targetStatus,
    DataScope? scope,
  }) {
    final result = CompleteUnitRequest._();
    if (unitId != null) result.unitId = unitId;
    if (productId != null) result.productId = productId;
    if (storageZone != null) result.storageZone = storageZone;
    if (targetStatus != null) result.targetStatus = targetStatus;
    if (scope != null) result.scope = scope;
    return result;
  }

  CompleteUnitRequest._();

  factory CompleteUnitRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompleteUnitRequest()..mergeFromBuffer(data, registry);
  factory CompleteUnitRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CompleteUnitRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CompleteUnitRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: CompleteUnitRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..aE<StorageZone>(3, _omitFieldNames ? '' : 'storageZone',
        enumValues: StorageZone.values)
    ..aE<UnitStatus>(4, _omitFieldNames ? '' : 'targetStatus',
        enumValues: UnitStatus.values)
    ..aOM<DataScope>(5, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompleteUnitRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CompleteUnitRequest copyWith(void Function(CompleteUnitRequest) updates) =>
      super.copyWith((message) => updates(message as CompleteUnitRequest))
          as CompleteUnitRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use CompleteUnitRequest() / CompleteUnitRequest.new instead')
  static CompleteUnitRequest create() => CompleteUnitRequest._();
  static $pb.GeneratedMessage $_createMessage() => CompleteUnitRequest._();
  @$core.override
  CompleteUnitRequest createEmptyInstance() => CompleteUnitRequest._();
  @$core.pragma('dart2js:noInline')
  static CompleteUnitRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CompleteUnitRequest>(
          CompleteUnitRequest.create);
  static CompleteUnitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => $_clearField(2);

  @$pb.TagNumber(3)
  StorageZone get storageZone => $_getN(2);
  @$pb.TagNumber(3)
  set storageZone(StorageZone value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasStorageZone() => $_has(2);
  @$pb.TagNumber(3)
  void clearStorageZone() => $_clearField(3);

  @$pb.TagNumber(4)
  UnitStatus get targetStatus => $_getN(3);
  @$pb.TagNumber(4)
  set targetStatus(UnitStatus value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTargetStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetStatus() => $_clearField(4);

  @$pb.TagNumber(5)
  DataScope get scope => $_getN(4);
  @$pb.TagNumber(5)
  set scope(DataScope value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasScope() => $_has(4);
  @$pb.TagNumber(5)
  void clearScope() => $_clearField(5);
  @$pb.TagNumber(5)
  DataScope ensureScope() => $_ensure(4);
}

class RestoreUnitRequest extends $pb.GeneratedMessage {
  factory RestoreUnitRequest({
    $core.String? unitId,
    DataScope? scope,
  }) {
    final result = RestoreUnitRequest._();
    if (unitId != null) result.unitId = unitId;
    if (scope != null) result.scope = scope;
    return result;
  }

  RestoreUnitRequest._();

  factory RestoreUnitRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RestoreUnitRequest()..mergeFromBuffer(data, registry);
  factory RestoreUnitRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RestoreUnitRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RestoreUnitRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: RestoreUnitRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..aOM<DataScope>(2, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RestoreUnitRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RestoreUnitRequest copyWith(void Function(RestoreUnitRequest) updates) =>
      super.copyWith((message) => updates(message as RestoreUnitRequest))
          as RestoreUnitRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RestoreUnitRequest() / RestoreUnitRequest.new instead')
  static RestoreUnitRequest create() => RestoreUnitRequest._();
  static $pb.GeneratedMessage $_createMessage() => RestoreUnitRequest._();
  @$core.override
  RestoreUnitRequest createEmptyInstance() => RestoreUnitRequest._();
  @$core.pragma('dart2js:noInline')
  static RestoreUnitRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RestoreUnitRequest>(
          RestoreUnitRequest.create);
  static RestoreUnitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => $_clearField(1);

  @$pb.TagNumber(2)
  DataScope get scope => $_getN(1);
  @$pb.TagNumber(2)
  set scope(DataScope value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);
  @$pb.TagNumber(2)
  DataScope ensureScope() => $_ensure(1);
}

class MoveToZoneRequest extends $pb.GeneratedMessage {
  factory MoveToZoneRequest({
    $core.String? unitId,
    $core.String? productId,
    StorageZone? fromZone,
    StorageZone? targetZone,
    $core.bool? forceFreeze,
    DataScope? scope,
  }) {
    final result = MoveToZoneRequest._();
    if (unitId != null) result.unitId = unitId;
    if (productId != null) result.productId = productId;
    if (fromZone != null) result.fromZone = fromZone;
    if (targetZone != null) result.targetZone = targetZone;
    if (forceFreeze != null) result.forceFreeze = forceFreeze;
    if (scope != null) result.scope = scope;
    return result;
  }

  MoveToZoneRequest._();

  factory MoveToZoneRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MoveToZoneRequest()..mergeFromBuffer(data, registry);
  factory MoveToZoneRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MoveToZoneRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MoveToZoneRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: MoveToZoneRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..aOS(2, _omitFieldNames ? '' : 'productId')
    ..aE<StorageZone>(3, _omitFieldNames ? '' : 'fromZone',
        enumValues: StorageZone.values)
    ..aE<StorageZone>(4, _omitFieldNames ? '' : 'targetZone',
        enumValues: StorageZone.values)
    ..aOB(5, _omitFieldNames ? '' : 'forceFreeze')
    ..aOM<DataScope>(6, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MoveToZoneRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MoveToZoneRequest copyWith(void Function(MoveToZoneRequest) updates) =>
      super.copyWith((message) => updates(message as MoveToZoneRequest))
          as MoveToZoneRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MoveToZoneRequest() / MoveToZoneRequest.new instead')
  static MoveToZoneRequest create() => MoveToZoneRequest._();
  static $pb.GeneratedMessage $_createMessage() => MoveToZoneRequest._();
  @$core.override
  MoveToZoneRequest createEmptyInstance() => MoveToZoneRequest._();
  @$core.pragma('dart2js:noInline')
  static MoveToZoneRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MoveToZoneRequest>(
          MoveToZoneRequest.create);
  static MoveToZoneRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get productId => $_getSZ(1);
  @$pb.TagNumber(2)
  set productId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProductId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProductId() => $_clearField(2);

  @$pb.TagNumber(3)
  StorageZone get fromZone => $_getN(2);
  @$pb.TagNumber(3)
  set fromZone(StorageZone value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFromZone() => $_has(2);
  @$pb.TagNumber(3)
  void clearFromZone() => $_clearField(3);

  @$pb.TagNumber(4)
  StorageZone get targetZone => $_getN(3);
  @$pb.TagNumber(4)
  set targetZone(StorageZone value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTargetZone() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetZone() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get forceFreeze => $_getBF(4);
  @$pb.TagNumber(5)
  set forceFreeze($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasForceFreeze() => $_has(4);
  @$pb.TagNumber(5)
  void clearForceFreeze() => $_clearField(5);

  @$pb.TagNumber(6)
  DataScope get scope => $_getN(5);
  @$pb.TagNumber(6)
  set scope(DataScope value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasScope() => $_has(5);
  @$pb.TagNumber(6)
  void clearScope() => $_clearField(6);
  @$pb.TagNumber(6)
  DataScope ensureScope() => $_ensure(5);
}

class MoveToZoneResponse extends $pb.GeneratedMessage {
  factory MoveToZoneResponse({
    $core.bool? moved,
    FreezePolicy? freezePolicy,
    $core.String? warningMessage,
    InventoryUnit? unit,
    DataScope? scope,
  }) {
    final result = MoveToZoneResponse._();
    if (moved != null) result.moved = moved;
    if (freezePolicy != null) result.freezePolicy = freezePolicy;
    if (warningMessage != null) result.warningMessage = warningMessage;
    if (unit != null) result.unit = unit;
    if (scope != null) result.scope = scope;
    return result;
  }

  MoveToZoneResponse._();

  factory MoveToZoneResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MoveToZoneResponse()..mergeFromBuffer(data, registry);
  factory MoveToZoneResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MoveToZoneResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MoveToZoneResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: MoveToZoneResponse.create)
    ..aOB(1, _omitFieldNames ? '' : 'moved')
    ..aE<FreezePolicy>(2, _omitFieldNames ? '' : 'freezePolicy',
        enumValues: FreezePolicy.values)
    ..aOS(3, _omitFieldNames ? '' : 'warningMessage')
    ..aOM<InventoryUnit>(4, _omitFieldNames ? '' : 'unit',
        subBuilder: InventoryUnit.create)
    ..aOM<DataScope>(5, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MoveToZoneResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MoveToZoneResponse copyWith(void Function(MoveToZoneResponse) updates) =>
      super.copyWith((message) => updates(message as MoveToZoneResponse))
          as MoveToZoneResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MoveToZoneResponse() / MoveToZoneResponse.new instead')
  static MoveToZoneResponse create() => MoveToZoneResponse._();
  static $pb.GeneratedMessage $_createMessage() => MoveToZoneResponse._();
  @$core.override
  MoveToZoneResponse createEmptyInstance() => MoveToZoneResponse._();
  @$core.pragma('dart2js:noInline')
  static MoveToZoneResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MoveToZoneResponse>(
          MoveToZoneResponse.create);
  static MoveToZoneResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get moved => $_getBF(0);
  @$pb.TagNumber(1)
  set moved($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMoved() => $_has(0);
  @$pb.TagNumber(1)
  void clearMoved() => $_clearField(1);

  @$pb.TagNumber(2)
  FreezePolicy get freezePolicy => $_getN(1);
  @$pb.TagNumber(2)
  set freezePolicy(FreezePolicy value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFreezePolicy() => $_has(1);
  @$pb.TagNumber(2)
  void clearFreezePolicy() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get warningMessage => $_getSZ(2);
  @$pb.TagNumber(3)
  set warningMessage($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWarningMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearWarningMessage() => $_clearField(3);

  @$pb.TagNumber(4)
  InventoryUnit get unit => $_getN(3);
  @$pb.TagNumber(4)
  set unit(InventoryUnit value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasUnit() => $_has(3);
  @$pb.TagNumber(4)
  void clearUnit() => $_clearField(4);
  @$pb.TagNumber(4)
  InventoryUnit ensureUnit() => $_ensure(3);

  @$pb.TagNumber(5)
  DataScope get scope => $_getN(4);
  @$pb.TagNumber(5)
  set scope(DataScope value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasScope() => $_has(4);
  @$pb.TagNumber(5)
  void clearScope() => $_clearField(5);
  @$pb.TagNumber(5)
  DataScope ensureScope() => $_ensure(4);
}

class UpdateUnitRequest extends $pb.GeneratedMessage {
  factory UpdateUnitRequest({
    $core.String? unitId,
    $fixnum.Int64? sealedExpiresAtUnix,
    $core.String? quantityLabel,
    DataScope? scope,
  }) {
    final result = UpdateUnitRequest._();
    if (unitId != null) result.unitId = unitId;
    if (sealedExpiresAtUnix != null)
      result.sealedExpiresAtUnix = sealedExpiresAtUnix;
    if (quantityLabel != null) result.quantityLabel = quantityLabel;
    if (scope != null) result.scope = scope;
    return result;
  }

  UpdateUnitRequest._();

  factory UpdateUnitRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateUnitRequest()..mergeFromBuffer(data, registry);
  factory UpdateUnitRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateUnitRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateUnitRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: UpdateUnitRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'unitId')
    ..aInt64(2, _omitFieldNames ? '' : 'sealedExpiresAtUnix')
    ..aOS(3, _omitFieldNames ? '' : 'quantityLabel')
    ..aOM<DataScope>(4, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateUnitRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateUnitRequest copyWith(void Function(UpdateUnitRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateUnitRequest))
          as UpdateUnitRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateUnitRequest() / UpdateUnitRequest.new instead')
  static UpdateUnitRequest create() => UpdateUnitRequest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateUnitRequest._();
  @$core.override
  UpdateUnitRequest createEmptyInstance() => UpdateUnitRequest._();
  @$core.pragma('dart2js:noInline')
  static UpdateUnitRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateUnitRequest>(
          UpdateUnitRequest.create);
  static UpdateUnitRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitId => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnitId() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get sealedExpiresAtUnix => $_getI64(1);
  @$pb.TagNumber(2)
  set sealedExpiresAtUnix($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSealedExpiresAtUnix() => $_has(1);
  @$pb.TagNumber(2)
  void clearSealedExpiresAtUnix() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get quantityLabel => $_getSZ(2);
  @$pb.TagNumber(3)
  set quantityLabel($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasQuantityLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearQuantityLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  DataScope get scope => $_getN(3);
  @$pb.TagNumber(4)
  set scope(DataScope value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasScope() => $_has(3);
  @$pb.TagNumber(4)
  void clearScope() => $_clearField(4);
  @$pb.TagNumber(4)
  DataScope ensureScope() => $_ensure(3);
}

class SyncSnapshotRequest extends $pb.GeneratedMessage {
  factory SyncSnapshotRequest({
    $fixnum.Int64? sinceUnix,
    DataScope? scope,
  }) {
    final result = SyncSnapshotRequest._();
    if (sinceUnix != null) result.sinceUnix = sinceUnix;
    if (scope != null) result.scope = scope;
    return result;
  }

  SyncSnapshotRequest._();

  factory SyncSnapshotRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncSnapshotRequest()..mergeFromBuffer(data, registry);
  factory SyncSnapshotRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncSnapshotRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncSnapshotRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: SyncSnapshotRequest.create)
    ..aInt64(1, _omitFieldNames ? '' : 'sinceUnix')
    ..aOM<DataScope>(2, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncSnapshotRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncSnapshotRequest copyWith(void Function(SyncSnapshotRequest) updates) =>
      super.copyWith((message) => updates(message as SyncSnapshotRequest))
          as SyncSnapshotRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use SyncSnapshotRequest() / SyncSnapshotRequest.new instead')
  static SyncSnapshotRequest create() => SyncSnapshotRequest._();
  static $pb.GeneratedMessage $_createMessage() => SyncSnapshotRequest._();
  @$core.override
  SyncSnapshotRequest createEmptyInstance() => SyncSnapshotRequest._();
  @$core.pragma('dart2js:noInline')
  static SyncSnapshotRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SyncSnapshotRequest>(
          SyncSnapshotRequest.create);
  static SyncSnapshotRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get sinceUnix => $_getI64(0);
  @$pb.TagNumber(1)
  set sinceUnix($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSinceUnix() => $_has(0);
  @$pb.TagNumber(1)
  void clearSinceUnix() => $_clearField(1);

  @$pb.TagNumber(2)
  DataScope get scope => $_getN(1);
  @$pb.TagNumber(2)
  set scope(DataScope value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);
  @$pb.TagNumber(2)
  DataScope ensureScope() => $_ensure(1);
}

class SyncSnapshotResponse extends $pb.GeneratedMessage {
  factory SyncSnapshotResponse({
    $core.Iterable<InventoryUnit>? units,
    $core.Iterable<CatalogProduct>? catalogProducts,
    $core.Iterable<Category>? categories,
    $core.Iterable<ShoppingList>? shoppingLists,
    $fixnum.Int64? serverTimeUnix,
    DataScope? scope,
  }) {
    final result = SyncSnapshotResponse._();
    if (units != null) result.units.addAll(units);
    if (catalogProducts != null) result.catalogProducts.addAll(catalogProducts);
    if (categories != null) result.categories.addAll(categories);
    if (shoppingLists != null) result.shoppingLists.addAll(shoppingLists);
    if (serverTimeUnix != null) result.serverTimeUnix = serverTimeUnix;
    if (scope != null) result.scope = scope;
    return result;
  }

  SyncSnapshotResponse._();

  factory SyncSnapshotResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncSnapshotResponse()..mergeFromBuffer(data, registry);
  factory SyncSnapshotResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncSnapshotResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncSnapshotResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: SyncSnapshotResponse.create)
    ..pPM<InventoryUnit>(1, _omitFieldNames ? '' : 'units',
        subBuilder: InventoryUnit.create)
    ..pPM<CatalogProduct>(2, _omitFieldNames ? '' : 'catalogProducts',
        subBuilder: CatalogProduct.create)
    ..pPM<Category>(3, _omitFieldNames ? '' : 'categories',
        subBuilder: Category.create)
    ..pPM<ShoppingList>(4, _omitFieldNames ? '' : 'shoppingLists',
        subBuilder: ShoppingList.create)
    ..aInt64(5, _omitFieldNames ? '' : 'serverTimeUnix')
    ..aOM<DataScope>(6, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncSnapshotResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncSnapshotResponse copyWith(void Function(SyncSnapshotResponse) updates) =>
      super.copyWith((message) => updates(message as SyncSnapshotResponse))
          as SyncSnapshotResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use SyncSnapshotResponse() / SyncSnapshotResponse.new instead')
  static SyncSnapshotResponse create() => SyncSnapshotResponse._();
  static $pb.GeneratedMessage $_createMessage() => SyncSnapshotResponse._();
  @$core.override
  SyncSnapshotResponse createEmptyInstance() => SyncSnapshotResponse._();
  @$core.pragma('dart2js:noInline')
  static SyncSnapshotResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SyncSnapshotResponse>(
          SyncSnapshotResponse.create);
  static SyncSnapshotResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<InventoryUnit> get units => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<CatalogProduct> get catalogProducts => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<Category> get categories => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<ShoppingList> get shoppingLists => $_getList(3);

  @$pb.TagNumber(5)
  $fixnum.Int64 get serverTimeUnix => $_getI64(4);
  @$pb.TagNumber(5)
  set serverTimeUnix($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasServerTimeUnix() => $_has(4);
  @$pb.TagNumber(5)
  void clearServerTimeUnix() => $_clearField(5);

  @$pb.TagNumber(6)
  DataScope get scope => $_getN(5);
  @$pb.TagNumber(6)
  set scope(DataScope value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasScope() => $_has(5);
  @$pb.TagNumber(6)
  void clearScope() => $_clearField(6);
  @$pb.TagNumber(6)
  DataScope ensureScope() => $_ensure(5);
}

class ShoppingListItem extends $pb.GeneratedMessage {
  factory ShoppingListItem({
    $core.String? id,
    $core.String? listId,
    $core.String? title,
    $core.String? quantityLabel,
    $core.bool? isChecked,
    $core.int? sortOrder,
    $fixnum.Int64? updatedAtUnix,
    DataScope? scope,
  }) {
    final result = ShoppingListItem._();
    if (id != null) result.id = id;
    if (listId != null) result.listId = listId;
    if (title != null) result.title = title;
    if (quantityLabel != null) result.quantityLabel = quantityLabel;
    if (isChecked != null) result.isChecked = isChecked;
    if (sortOrder != null) result.sortOrder = sortOrder;
    if (updatedAtUnix != null) result.updatedAtUnix = updatedAtUnix;
    if (scope != null) result.scope = scope;
    return result;
  }

  ShoppingListItem._();

  factory ShoppingListItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShoppingListItem()..mergeFromBuffer(data, registry);
  factory ShoppingListItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShoppingListItem()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShoppingListItem',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ShoppingListItem.create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'listId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'quantityLabel')
    ..aOB(5, _omitFieldNames ? '' : 'isChecked')
    ..aI(6, _omitFieldNames ? '' : 'sortOrder')
    ..aInt64(7, _omitFieldNames ? '' : 'updatedAtUnix')
    ..aOM<DataScope>(8, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShoppingListItem clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShoppingListItem copyWith(void Function(ShoppingListItem) updates) =>
      super.copyWith((message) => updates(message as ShoppingListItem))
          as ShoppingListItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ShoppingListItem() / ShoppingListItem.new instead')
  static ShoppingListItem create() => ShoppingListItem._();
  static $pb.GeneratedMessage $_createMessage() => ShoppingListItem._();
  @$core.override
  ShoppingListItem createEmptyInstance() => ShoppingListItem._();
  @$core.pragma('dart2js:noInline')
  static ShoppingListItem getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ShoppingListItem>(
          ShoppingListItem.create);
  static ShoppingListItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get listId => $_getSZ(1);
  @$pb.TagNumber(2)
  set listId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasListId() => $_has(1);
  @$pb.TagNumber(2)
  void clearListId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get quantityLabel => $_getSZ(3);
  @$pb.TagNumber(4)
  set quantityLabel($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasQuantityLabel() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuantityLabel() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get isChecked => $_getBF(4);
  @$pb.TagNumber(5)
  set isChecked($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIsChecked() => $_has(4);
  @$pb.TagNumber(5)
  void clearIsChecked() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get sortOrder => $_getIZ(5);
  @$pb.TagNumber(6)
  set sortOrder($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSortOrder() => $_has(5);
  @$pb.TagNumber(6)
  void clearSortOrder() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get updatedAtUnix => $_getI64(6);
  @$pb.TagNumber(7)
  set updatedAtUnix($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUpdatedAtUnix() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdatedAtUnix() => $_clearField(7);

  @$pb.TagNumber(8)
  DataScope get scope => $_getN(7);
  @$pb.TagNumber(8)
  set scope(DataScope value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasScope() => $_has(7);
  @$pb.TagNumber(8)
  void clearScope() => $_clearField(8);
  @$pb.TagNumber(8)
  DataScope ensureScope() => $_ensure(7);
}

class ShoppingList extends $pb.GeneratedMessage {
  factory ShoppingList({
    $core.String? id,
    $core.String? title,
    $core.String? shareToken,
    $core.String? shareUrl,
    $core.bool? shareEditable,
    $core.int? reminderDaysMask,
    $core.String? reminderTime,
    $core.Iterable<ShoppingListItem>? items,
    $fixnum.Int64? updatedAtUnix,
    DataScope? scope,
  }) {
    final result = ShoppingList._();
    if (id != null) result.id = id;
    if (title != null) result.title = title;
    if (shareToken != null) result.shareToken = shareToken;
    if (shareUrl != null) result.shareUrl = shareUrl;
    if (shareEditable != null) result.shareEditable = shareEditable;
    if (reminderDaysMask != null) result.reminderDaysMask = reminderDaysMask;
    if (reminderTime != null) result.reminderTime = reminderTime;
    if (items != null) result.items.addAll(items);
    if (updatedAtUnix != null) result.updatedAtUnix = updatedAtUnix;
    if (scope != null) result.scope = scope;
    return result;
  }

  ShoppingList._();

  factory ShoppingList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShoppingList()..mergeFromBuffer(data, registry);
  factory ShoppingList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShoppingList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShoppingList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ShoppingList.create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOS(3, _omitFieldNames ? '' : 'shareToken')
    ..aOS(4, _omitFieldNames ? '' : 'shareUrl')
    ..aOB(5, _omitFieldNames ? '' : 'shareEditable')
    ..aI(6, _omitFieldNames ? '' : 'reminderDaysMask')
    ..aOS(7, _omitFieldNames ? '' : 'reminderTime')
    ..pPM<ShoppingListItem>(8, _omitFieldNames ? '' : 'items',
        subBuilder: ShoppingListItem.create)
    ..aInt64(9, _omitFieldNames ? '' : 'updatedAtUnix')
    ..aOM<DataScope>(10, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShoppingList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShoppingList copyWith(void Function(ShoppingList) updates) =>
      super.copyWith((message) => updates(message as ShoppingList))
          as ShoppingList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ShoppingList() / ShoppingList.new instead')
  static ShoppingList create() => ShoppingList._();
  static $pb.GeneratedMessage $_createMessage() => ShoppingList._();
  @$core.override
  ShoppingList createEmptyInstance() => ShoppingList._();
  @$core.pragma('dart2js:noInline')
  static ShoppingList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ShoppingList>(
          ShoppingList.create);
  static ShoppingList? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get shareToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set shareToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasShareToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearShareToken() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get shareUrl => $_getSZ(3);
  @$pb.TagNumber(4)
  set shareUrl($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasShareUrl() => $_has(3);
  @$pb.TagNumber(4)
  void clearShareUrl() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get shareEditable => $_getBF(4);
  @$pb.TagNumber(5)
  set shareEditable($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasShareEditable() => $_has(4);
  @$pb.TagNumber(5)
  void clearShareEditable() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get reminderDaysMask => $_getIZ(5);
  @$pb.TagNumber(6)
  set reminderDaysMask($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReminderDaysMask() => $_has(5);
  @$pb.TagNumber(6)
  void clearReminderDaysMask() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get reminderTime => $_getSZ(6);
  @$pb.TagNumber(7)
  set reminderTime($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasReminderTime() => $_has(6);
  @$pb.TagNumber(7)
  void clearReminderTime() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<ShoppingListItem> get items => $_getList(7);

  @$pb.TagNumber(9)
  $fixnum.Int64 get updatedAtUnix => $_getI64(8);
  @$pb.TagNumber(9)
  set updatedAtUnix($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasUpdatedAtUnix() => $_has(8);
  @$pb.TagNumber(9)
  void clearUpdatedAtUnix() => $_clearField(9);

  @$pb.TagNumber(10)
  DataScope get scope => $_getN(9);
  @$pb.TagNumber(10)
  set scope(DataScope value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasScope() => $_has(9);
  @$pb.TagNumber(10)
  void clearScope() => $_clearField(10);
  @$pb.TagNumber(10)
  DataScope ensureScope() => $_ensure(9);
}

class ListShoppingListsRequest extends $pb.GeneratedMessage {
  factory ListShoppingListsRequest({
    DataScope? scope,
  }) {
    final result = ListShoppingListsRequest._();
    if (scope != null) result.scope = scope;
    return result;
  }

  ListShoppingListsRequest._();

  factory ListShoppingListsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShoppingListsRequest()..mergeFromBuffer(data, registry);
  factory ListShoppingListsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShoppingListsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListShoppingListsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ListShoppingListsRequest.create)
    ..aOM<DataScope>(1, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShoppingListsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShoppingListsRequest copyWith(
          void Function(ListShoppingListsRequest) updates) =>
      super.copyWith((message) => updates(message as ListShoppingListsRequest))
          as ListShoppingListsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListShoppingListsRequest() / ListShoppingListsRequest.new instead')
  static ListShoppingListsRequest create() => ListShoppingListsRequest._();
  static $pb.GeneratedMessage $_createMessage() => ListShoppingListsRequest._();
  @$core.override
  ListShoppingListsRequest createEmptyInstance() =>
      ListShoppingListsRequest._();
  @$core.pragma('dart2js:noInline')
  static ListShoppingListsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListShoppingListsRequest>(
          ListShoppingListsRequest.create);
  static ListShoppingListsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  DataScope get scope => $_getN(0);
  @$pb.TagNumber(1)
  set scope(DataScope value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasScope() => $_has(0);
  @$pb.TagNumber(1)
  void clearScope() => $_clearField(1);
  @$pb.TagNumber(1)
  DataScope ensureScope() => $_ensure(0);
}

class ListShoppingListsResponse extends $pb.GeneratedMessage {
  factory ListShoppingListsResponse({
    $core.Iterable<ShoppingList>? lists,
    DataScope? scope,
  }) {
    final result = ListShoppingListsResponse._();
    if (lists != null) result.lists.addAll(lists);
    if (scope != null) result.scope = scope;
    return result;
  }

  ListShoppingListsResponse._();

  factory ListShoppingListsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShoppingListsResponse()..mergeFromBuffer(data, registry);
  factory ListShoppingListsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ListShoppingListsResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListShoppingListsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ListShoppingListsResponse.create)
    ..pPM<ShoppingList>(1, _omitFieldNames ? '' : 'lists',
        subBuilder: ShoppingList.create)
    ..aOM<DataScope>(2, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShoppingListsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListShoppingListsResponse copyWith(
          void Function(ListShoppingListsResponse) updates) =>
      super.copyWith((message) => updates(message as ListShoppingListsResponse))
          as ListShoppingListsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ListShoppingListsResponse() / ListShoppingListsResponse.new instead')
  static ListShoppingListsResponse create() => ListShoppingListsResponse._();
  static $pb.GeneratedMessage $_createMessage() =>
      ListShoppingListsResponse._();
  @$core.override
  ListShoppingListsResponse createEmptyInstance() =>
      ListShoppingListsResponse._();
  @$core.pragma('dart2js:noInline')
  static ListShoppingListsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListShoppingListsResponse>(
          ListShoppingListsResponse.create);
  static ListShoppingListsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ShoppingList> get lists => $_getList(0);

  @$pb.TagNumber(2)
  DataScope get scope => $_getN(1);
  @$pb.TagNumber(2)
  set scope(DataScope value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);
  @$pb.TagNumber(2)
  DataScope ensureScope() => $_ensure(1);
}

class UpsertShoppingListRequest extends $pb.GeneratedMessage {
  factory UpsertShoppingListRequest({
    $core.String? id,
    $core.String? title,
    $core.int? reminderDaysMask,
    $core.String? reminderTime,
    DataScope? scope,
  }) {
    final result = UpsertShoppingListRequest._();
    if (id != null) result.id = id;
    if (title != null) result.title = title;
    if (reminderDaysMask != null) result.reminderDaysMask = reminderDaysMask;
    if (reminderTime != null) result.reminderTime = reminderTime;
    if (scope != null) result.scope = scope;
    return result;
  }

  UpsertShoppingListRequest._();

  factory UpsertShoppingListRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertShoppingListRequest()..mergeFromBuffer(data, registry);
  factory UpsertShoppingListRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertShoppingListRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertShoppingListRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: UpsertShoppingListRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aI(3, _omitFieldNames ? '' : 'reminderDaysMask')
    ..aOS(4, _omitFieldNames ? '' : 'reminderTime')
    ..aOM<DataScope>(5, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertShoppingListRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertShoppingListRequest copyWith(
          void Function(UpsertShoppingListRequest) updates) =>
      super.copyWith((message) => updates(message as UpsertShoppingListRequest))
          as UpsertShoppingListRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertShoppingListRequest() / UpsertShoppingListRequest.new instead')
  static UpsertShoppingListRequest create() => UpsertShoppingListRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertShoppingListRequest._();
  @$core.override
  UpsertShoppingListRequest createEmptyInstance() =>
      UpsertShoppingListRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertShoppingListRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertShoppingListRequest>(
          UpsertShoppingListRequest.create);
  static UpsertShoppingListRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get reminderDaysMask => $_getIZ(2);
  @$pb.TagNumber(3)
  set reminderDaysMask($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReminderDaysMask() => $_has(2);
  @$pb.TagNumber(3)
  void clearReminderDaysMask() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get reminderTime => $_getSZ(3);
  @$pb.TagNumber(4)
  set reminderTime($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReminderTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearReminderTime() => $_clearField(4);

  @$pb.TagNumber(5)
  DataScope get scope => $_getN(4);
  @$pb.TagNumber(5)
  set scope(DataScope value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasScope() => $_has(4);
  @$pb.TagNumber(5)
  void clearScope() => $_clearField(5);
  @$pb.TagNumber(5)
  DataScope ensureScope() => $_ensure(4);
}

class DeleteShoppingListRequest extends $pb.GeneratedMessage {
  factory DeleteShoppingListRequest({
    $core.String? id,
    DataScope? scope,
  }) {
    final result = DeleteShoppingListRequest._();
    if (id != null) result.id = id;
    if (scope != null) result.scope = scope;
    return result;
  }

  DeleteShoppingListRequest._();

  factory DeleteShoppingListRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteShoppingListRequest()..mergeFromBuffer(data, registry);
  factory DeleteShoppingListRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteShoppingListRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteShoppingListRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: DeleteShoppingListRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOM<DataScope>(2, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteShoppingListRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteShoppingListRequest copyWith(
          void Function(DeleteShoppingListRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteShoppingListRequest))
          as DeleteShoppingListRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteShoppingListRequest() / DeleteShoppingListRequest.new instead')
  static DeleteShoppingListRequest create() => DeleteShoppingListRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteShoppingListRequest._();
  @$core.override
  DeleteShoppingListRequest createEmptyInstance() =>
      DeleteShoppingListRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteShoppingListRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteShoppingListRequest>(
          DeleteShoppingListRequest.create);
  static DeleteShoppingListRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  DataScope get scope => $_getN(1);
  @$pb.TagNumber(2)
  set scope(DataScope value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);
  @$pb.TagNumber(2)
  DataScope ensureScope() => $_ensure(1);
}

class UpsertShoppingItemRequest extends $pb.GeneratedMessage {
  factory UpsertShoppingItemRequest({
    $core.String? id,
    $core.String? listId,
    $core.String? title,
    $core.String? quantityLabel,
    DataScope? scope,
  }) {
    final result = UpsertShoppingItemRequest._();
    if (id != null) result.id = id;
    if (listId != null) result.listId = listId;
    if (title != null) result.title = title;
    if (quantityLabel != null) result.quantityLabel = quantityLabel;
    if (scope != null) result.scope = scope;
    return result;
  }

  UpsertShoppingItemRequest._();

  factory UpsertShoppingItemRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertShoppingItemRequest()..mergeFromBuffer(data, registry);
  factory UpsertShoppingItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpsertShoppingItemRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpsertShoppingItemRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: UpsertShoppingItemRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'listId')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'quantityLabel')
    ..aOM<DataScope>(5, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertShoppingItemRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpsertShoppingItemRequest copyWith(
          void Function(UpsertShoppingItemRequest) updates) =>
      super.copyWith((message) => updates(message as UpsertShoppingItemRequest))
          as UpsertShoppingItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UpsertShoppingItemRequest() / UpsertShoppingItemRequest.new instead')
  static UpsertShoppingItemRequest create() => UpsertShoppingItemRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      UpsertShoppingItemRequest._();
  @$core.override
  UpsertShoppingItemRequest createEmptyInstance() =>
      UpsertShoppingItemRequest._();
  @$core.pragma('dart2js:noInline')
  static UpsertShoppingItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpsertShoppingItemRequest>(
          UpsertShoppingItemRequest.create);
  static UpsertShoppingItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get listId => $_getSZ(1);
  @$pb.TagNumber(2)
  set listId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasListId() => $_has(1);
  @$pb.TagNumber(2)
  void clearListId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get quantityLabel => $_getSZ(3);
  @$pb.TagNumber(4)
  set quantityLabel($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasQuantityLabel() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuantityLabel() => $_clearField(4);

  @$pb.TagNumber(5)
  DataScope get scope => $_getN(4);
  @$pb.TagNumber(5)
  set scope(DataScope value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasScope() => $_has(4);
  @$pb.TagNumber(5)
  void clearScope() => $_clearField(5);
  @$pb.TagNumber(5)
  DataScope ensureScope() => $_ensure(4);
}

class ToggleShoppingItemRequest extends $pb.GeneratedMessage {
  factory ToggleShoppingItemRequest({
    $core.String? itemId,
    $core.bool? isChecked,
    DataScope? scope,
  }) {
    final result = ToggleShoppingItemRequest._();
    if (itemId != null) result.itemId = itemId;
    if (isChecked != null) result.isChecked = isChecked;
    if (scope != null) result.scope = scope;
    return result;
  }

  ToggleShoppingItemRequest._();

  factory ToggleShoppingItemRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToggleShoppingItemRequest()..mergeFromBuffer(data, registry);
  factory ToggleShoppingItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ToggleShoppingItemRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ToggleShoppingItemRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ToggleShoppingItemRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'itemId')
    ..aOB(2, _omitFieldNames ? '' : 'isChecked')
    ..aOM<DataScope>(3, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToggleShoppingItemRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ToggleShoppingItemRequest copyWith(
          void Function(ToggleShoppingItemRequest) updates) =>
      super.copyWith((message) => updates(message as ToggleShoppingItemRequest))
          as ToggleShoppingItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use ToggleShoppingItemRequest() / ToggleShoppingItemRequest.new instead')
  static ToggleShoppingItemRequest create() => ToggleShoppingItemRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      ToggleShoppingItemRequest._();
  @$core.override
  ToggleShoppingItemRequest createEmptyInstance() =>
      ToggleShoppingItemRequest._();
  @$core.pragma('dart2js:noInline')
  static ToggleShoppingItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ToggleShoppingItemRequest>(
          ToggleShoppingItemRequest.create);
  static ToggleShoppingItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get itemId => $_getSZ(0);
  @$pb.TagNumber(1)
  set itemId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get isChecked => $_getBF(1);
  @$pb.TagNumber(2)
  set isChecked($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIsChecked() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsChecked() => $_clearField(2);

  @$pb.TagNumber(3)
  DataScope get scope => $_getN(2);
  @$pb.TagNumber(3)
  set scope(DataScope value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasScope() => $_has(2);
  @$pb.TagNumber(3)
  void clearScope() => $_clearField(3);
  @$pb.TagNumber(3)
  DataScope ensureScope() => $_ensure(2);
}

class DeleteShoppingItemRequest extends $pb.GeneratedMessage {
  factory DeleteShoppingItemRequest({
    $core.String? itemId,
    DataScope? scope,
  }) {
    final result = DeleteShoppingItemRequest._();
    if (itemId != null) result.itemId = itemId;
    if (scope != null) result.scope = scope;
    return result;
  }

  DeleteShoppingItemRequest._();

  factory DeleteShoppingItemRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteShoppingItemRequest()..mergeFromBuffer(data, registry);
  factory DeleteShoppingItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeleteShoppingItemRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteShoppingItemRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: DeleteShoppingItemRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'itemId')
    ..aOM<DataScope>(2, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteShoppingItemRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteShoppingItemRequest copyWith(
          void Function(DeleteShoppingItemRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteShoppingItemRequest))
          as DeleteShoppingItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use DeleteShoppingItemRequest() / DeleteShoppingItemRequest.new instead')
  static DeleteShoppingItemRequest create() => DeleteShoppingItemRequest._();
  static $pb.GeneratedMessage $_createMessage() =>
      DeleteShoppingItemRequest._();
  @$core.override
  DeleteShoppingItemRequest createEmptyInstance() =>
      DeleteShoppingItemRequest._();
  @$core.pragma('dart2js:noInline')
  static DeleteShoppingItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteShoppingItemRequest>(
          DeleteShoppingItemRequest.create);
  static DeleteShoppingItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get itemId => $_getSZ(0);
  @$pb.TagNumber(1)
  set itemId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemId() => $_clearField(1);

  @$pb.TagNumber(2)
  DataScope get scope => $_getN(1);
  @$pb.TagNumber(2)
  set scope(DataScope value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);
  @$pb.TagNumber(2)
  DataScope ensureScope() => $_ensure(1);
}

class UncheckAllItemsRequest extends $pb.GeneratedMessage {
  factory UncheckAllItemsRequest({
    $core.String? listId,
    DataScope? scope,
  }) {
    final result = UncheckAllItemsRequest._();
    if (listId != null) result.listId = listId;
    if (scope != null) result.scope = scope;
    return result;
  }

  UncheckAllItemsRequest._();

  factory UncheckAllItemsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UncheckAllItemsRequest()..mergeFromBuffer(data, registry);
  factory UncheckAllItemsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UncheckAllItemsRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UncheckAllItemsRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: UncheckAllItemsRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'listId')
    ..aOM<DataScope>(2, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UncheckAllItemsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UncheckAllItemsRequest copyWith(
          void Function(UncheckAllItemsRequest) updates) =>
      super.copyWith((message) => updates(message as UncheckAllItemsRequest))
          as UncheckAllItemsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use UncheckAllItemsRequest() / UncheckAllItemsRequest.new instead')
  static UncheckAllItemsRequest create() => UncheckAllItemsRequest._();
  static $pb.GeneratedMessage $_createMessage() => UncheckAllItemsRequest._();
  @$core.override
  UncheckAllItemsRequest createEmptyInstance() => UncheckAllItemsRequest._();
  @$core.pragma('dart2js:noInline')
  static UncheckAllItemsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UncheckAllItemsRequest>(
          UncheckAllItemsRequest.create);
  static UncheckAllItemsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get listId => $_getSZ(0);
  @$pb.TagNumber(1)
  set listId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasListId() => $_has(0);
  @$pb.TagNumber(1)
  void clearListId() => $_clearField(1);

  @$pb.TagNumber(2)
  DataScope get scope => $_getN(1);
  @$pb.TagNumber(2)
  set scope(DataScope value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);
  @$pb.TagNumber(2)
  DataScope ensureScope() => $_ensure(1);
}

class EnableShareLinkRequest extends $pb.GeneratedMessage {
  factory EnableShareLinkRequest({
    $core.String? listId,
    $core.bool? editable,
    $core.bool? regenerate,
    DataScope? scope,
  }) {
    final result = EnableShareLinkRequest._();
    if (listId != null) result.listId = listId;
    if (editable != null) result.editable = editable;
    if (regenerate != null) result.regenerate = regenerate;
    if (scope != null) result.scope = scope;
    return result;
  }

  EnableShareLinkRequest._();

  factory EnableShareLinkRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EnableShareLinkRequest()..mergeFromBuffer(data, registry);
  factory EnableShareLinkRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EnableShareLinkRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EnableShareLinkRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: EnableShareLinkRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'listId')
    ..aOB(2, _omitFieldNames ? '' : 'editable')
    ..aOB(3, _omitFieldNames ? '' : 'regenerate')
    ..aOM<DataScope>(4, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnableShareLinkRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnableShareLinkRequest copyWith(
          void Function(EnableShareLinkRequest) updates) =>
      super.copyWith((message) => updates(message as EnableShareLinkRequest))
          as EnableShareLinkRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use EnableShareLinkRequest() / EnableShareLinkRequest.new instead')
  static EnableShareLinkRequest create() => EnableShareLinkRequest._();
  static $pb.GeneratedMessage $_createMessage() => EnableShareLinkRequest._();
  @$core.override
  EnableShareLinkRequest createEmptyInstance() => EnableShareLinkRequest._();
  @$core.pragma('dart2js:noInline')
  static EnableShareLinkRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EnableShareLinkRequest>(
          EnableShareLinkRequest.create);
  static EnableShareLinkRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get listId => $_getSZ(0);
  @$pb.TagNumber(1)
  set listId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasListId() => $_has(0);
  @$pb.TagNumber(1)
  void clearListId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get editable => $_getBF(1);
  @$pb.TagNumber(2)
  set editable($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEditable() => $_has(1);
  @$pb.TagNumber(2)
  void clearEditable() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get regenerate => $_getBF(2);
  @$pb.TagNumber(3)
  set regenerate($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRegenerate() => $_has(2);
  @$pb.TagNumber(3)
  void clearRegenerate() => $_clearField(3);

  @$pb.TagNumber(4)
  DataScope get scope => $_getN(3);
  @$pb.TagNumber(4)
  set scope(DataScope value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasScope() => $_has(3);
  @$pb.TagNumber(4)
  void clearScope() => $_clearField(4);
  @$pb.TagNumber(4)
  DataScope ensureScope() => $_ensure(3);
}

class ShareLinkResponse extends $pb.GeneratedMessage {
  factory ShareLinkResponse({
    $core.String? shareToken,
    $core.String? shareUrl,
    $core.bool? editable,
    DataScope? scope,
  }) {
    final result = ShareLinkResponse._();
    if (shareToken != null) result.shareToken = shareToken;
    if (shareUrl != null) result.shareUrl = shareUrl;
    if (editable != null) result.editable = editable;
    if (scope != null) result.scope = scope;
    return result;
  }

  ShareLinkResponse._();

  factory ShareLinkResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShareLinkResponse()..mergeFromBuffer(data, registry);
  factory ShareLinkResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ShareLinkResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ShareLinkResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: ShareLinkResponse.create)
    ..aOS(1, _omitFieldNames ? '' : 'shareToken')
    ..aOS(2, _omitFieldNames ? '' : 'shareUrl')
    ..aOB(3, _omitFieldNames ? '' : 'editable')
    ..aOM<DataScope>(4, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShareLinkResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ShareLinkResponse copyWith(void Function(ShareLinkResponse) updates) =>
      super.copyWith((message) => updates(message as ShareLinkResponse))
          as ShareLinkResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ShareLinkResponse() / ShareLinkResponse.new instead')
  static ShareLinkResponse create() => ShareLinkResponse._();
  static $pb.GeneratedMessage $_createMessage() => ShareLinkResponse._();
  @$core.override
  ShareLinkResponse createEmptyInstance() => ShareLinkResponse._();
  @$core.pragma('dart2js:noInline')
  static ShareLinkResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ShareLinkResponse>(
          ShareLinkResponse.create);
  static ShareLinkResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get shareToken => $_getSZ(0);
  @$pb.TagNumber(1)
  set shareToken($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasShareToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearShareToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get shareUrl => $_getSZ(1);
  @$pb.TagNumber(2)
  set shareUrl($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasShareUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearShareUrl() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get editable => $_getBF(2);
  @$pb.TagNumber(3)
  set editable($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEditable() => $_has(2);
  @$pb.TagNumber(3)
  void clearEditable() => $_clearField(3);

  @$pb.TagNumber(4)
  DataScope get scope => $_getN(3);
  @$pb.TagNumber(4)
  set scope(DataScope value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasScope() => $_has(3);
  @$pb.TagNumber(4)
  void clearScope() => $_clearField(4);
  @$pb.TagNumber(4)
  DataScope ensureScope() => $_ensure(3);
}

class RevokeShareLinkRequest extends $pb.GeneratedMessage {
  factory RevokeShareLinkRequest({
    $core.String? listId,
    DataScope? scope,
  }) {
    final result = RevokeShareLinkRequest._();
    if (listId != null) result.listId = listId;
    if (scope != null) result.scope = scope;
    return result;
  }

  RevokeShareLinkRequest._();

  factory RevokeShareLinkRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeShareLinkRequest()..mergeFromBuffer(data, registry);
  factory RevokeShareLinkRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RevokeShareLinkRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeShareLinkRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'oxwaldfood.v1'),
      createEmptyInstance: RevokeShareLinkRequest.create)
    ..aOS(1, _omitFieldNames ? '' : 'listId')
    ..aOM<DataScope>(2, _omitFieldNames ? '' : 'scope',
        subBuilder: DataScope.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeShareLinkRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeShareLinkRequest copyWith(
          void Function(RevokeShareLinkRequest) updates) =>
      super.copyWith((message) => updates(message as RevokeShareLinkRequest))
          as RevokeShareLinkRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use RevokeShareLinkRequest() / RevokeShareLinkRequest.new instead')
  static RevokeShareLinkRequest create() => RevokeShareLinkRequest._();
  static $pb.GeneratedMessage $_createMessage() => RevokeShareLinkRequest._();
  @$core.override
  RevokeShareLinkRequest createEmptyInstance() => RevokeShareLinkRequest._();
  @$core.pragma('dart2js:noInline')
  static RevokeShareLinkRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeShareLinkRequest>(
          RevokeShareLinkRequest.create);
  static RevokeShareLinkRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get listId => $_getSZ(0);
  @$pb.TagNumber(1)
  set listId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasListId() => $_has(0);
  @$pb.TagNumber(1)
  void clearListId() => $_clearField(1);

  @$pb.TagNumber(2)
  DataScope get scope => $_getN(1);
  @$pb.TagNumber(2)
  set scope(DataScope value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasScope() => $_has(1);
  @$pb.TagNumber(2)
  void clearScope() => $_clearField(2);
  @$pb.TagNumber(2)
  DataScope ensureScope() => $_ensure(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
