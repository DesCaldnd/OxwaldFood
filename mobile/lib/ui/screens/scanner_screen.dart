import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'package:oxwaldfood/core/models/inventory_models.dart';
import 'package:oxwaldfood/core/parsers/date_ocr_parser.dart';
import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/local/local_db.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ecosystem/food_quick_actions.dart';
import 'package:oxwaldfood/gen/oxwaldfood/v1/oxwaldfood.pb.dart' as pb;
import 'package:oxwaldfood/ui/product_title_validation.dart';

class _QueuedScanItem {
  final CatalogProductModel product;
  final StorageZoneType zone;
  final DateTime expiresAt;
  final int weightGrams;
  final String serialCode;
  final bool hasChestnyZnak;

  const _QueuedScanItem({
    required this.product,
    required this.zone,
    required this.expiresAt,
    this.weightGrams = 0,
    this.serialCode = '',
    this.hasChestnyZnak = false,
  });
}

typedef ScannerCameraBuilder =
    Widget Function(
      BuildContext context,
      Future<void> Function(String rawCode) onDetect,
    );

class ScannerScreen extends StatefulWidget {
  final FoodRepository repo;
  final ScannerCameraBuilder? cameraBuilder;
  final FoodScanRequest? scanRequest;

  const ScannerScreen({
    super.key,
    required this.repo,
    this.cameraBuilder,
    this.scanRequest,
  });

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  final MobileScannerController _scannerController = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    formats: const [
      BarcodeFormat.ean13,
      BarcodeFormat.ean8,
      BarcodeFormat.upcA,
      BarcodeFormat.dataMatrix,
      BarcodeFormat.code128,
      BarcodeFormat.qrCode,
    ],
  );

  bool _conveyorMode = true;
  bool _trayExpanded = true;
  bool _processing = false;
  bool _flushingConveyor = false;
  bool _torchOn = false;
  String? _lastAutomaticRaw;
  final List<FoodScanRequest> _incomingScanQueue = [];
  bool _incomingScanScheduled = false;

  // Step-up Chestny Znak state
  ScanResolutionModel? _pendingChestnyZnak;

  // Conveyor queue ("Разбор пакета")
  final List<_QueuedScanItem> _conveyorQueue = [];

  @override
  void initState() {
    super.initState();
    final request = widget.scanRequest;
    if (request != null) _queueIncomingScan(request);
  }

  @override
  void didUpdateWidget(covariant ScannerScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final request = widget.scanRequest;
    if (request != null && !identical(oldWidget.scanRequest, request)) {
      _queueIncomingScan(request);
    }
  }

  bool _isCurrentRequest(FoodScanRequest? request) =>
      request == null || request.scope == widget.repo.selectedScope;

  void _queueIncomingScan(FoodScanRequest request) {
    if (request.barcode.trim().isEmpty || !_isCurrentRequest(request)) return;
    _incomingScanQueue.add(request);
    _scheduleIncomingScan();
  }

  void _scheduleIncomingScan() {
    if (!mounted || _incomingScanQueue.isEmpty || _incomingScanScheduled) {
      return;
    }
    _incomingScanScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _incomingScanScheduled = false;
      unawaited(_processNextIncomingScan());
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  Future<void> _processNextIncomingScan() async {
    if (!mounted || _processing) return;
    while (mounted && _incomingScanQueue.isNotEmpty && !_processing) {
      final request = _incomingScanQueue.removeAt(0);
      if (!_isCurrentRequest(request)) continue;
      await _handleBarcode(
        request.barcode,
        isUserInitiated: true,
        scanRequest: request,
      );
    }
  }

  @override
  void dispose() {
    _incomingScanQueue.clear();
    _scannerController.dispose();
    super.dispose();
  }

  Future<void> _handleBarcode(
    String rawCode, {
    bool isUserInitiated = false,
    FoodScanRequest? scanRequest,
  }) async {
    final trimmed = rawCode.trim();
    if (trimmed.isEmpty || _processing || !_isCurrentRequest(scanRequest)) {
      return;
    }

    // Camera plugins can emit the same barcode on every frame, including after
    // the old time-based cooldown. Only another code or an explicit user action
    // starts a new automatic scan of the same code.
    if (!isUserInitiated && _lastAutomaticRaw == trimmed) return;
    if (!isUserInitiated || scanRequest != null) _lastAutomaticRaw = trimmed;

    setState(() => _processing = true);

    try {
      final expectedGtin = _pendingChestnyZnak?.extractedGtin ?? '';
      final resolved = await widget.repo.resolveScan(
        trimmed,
        expectedGtin: expectedGtin,
      );
      if (!mounted || !_isCurrentRequest(scanRequest)) return;
      await _processScanResolution(resolved, scanRequest: scanRequest);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка обработки штрихкода: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _processing = false);
        _scheduleIncomingScan();
      }
    }
  }

  Future<void> _processScanResolution(
    ScanResolutionModel res, {
    FoodScanRequest? scanRequest,
  }) async {
    if (!_isCurrentRequest(scanRequest)) return;

    // 1. Weighted store barcode (20-29) not yet bound to a weighted product
    if (res.detectedType == pb.ScanCodeType.SCAN_CODE_TYPE_WEIGHTED_STORE &&
        !res.foundInCatalog &&
        res.weightedPluPrefix.isNotEmpty) {
      final boundProduct = await _showWeightedBindSheet(
        pluPrefix: res.weightedPluPrefix,
        weightGrams: res.weightGrams,
      );
      if (boundProduct == null || !mounted) return;
      final autoDays = boundProduct.shelfDaysForZone(boundProduct.defaultZone);
      await _commitOrEnqueue(
        _QueuedScanItem(
          product: boundProduct,
          zone: boundProduct.defaultZone,
          expiresAt: DateTime.now().add(Duration(days: autoDays)),
          weightGrams: res.weightGrams,
        ),
        scanRequest: scanRequest,
      );
      return;
    }

    // 2. Chestny Znak step-up: EAN scanned for a marked category -> ask user to scan square DataMatrix
    if (res.needsChestnyZnak && !res.chestnyZnakVerified) {
      setState(() => _pendingChestnyZnak = res);
      return;
    }

    // Clear step-up banner if we got a verified Chestny Znak or new product
    CatalogProductModel? product = res.product ?? _pendingChestnyZnak?.product;
    setState(() => _pendingChestnyZnak = null);

    // 3. Unknown product -> quick create sheet
    if (product == null) {
      product = await _showCreateProductSheet(gtin: res.extractedGtin);
      if (product == null || !mounted) return;
    }

    // 4. Determine expiry date: automatic (CZ GS1/API or auto category) OR manual + ML Kit OCR
    DateTime? finalExpiry = res.suggestedExpiresAt;
    StorageZoneType finalZone = res.suggestedZone;

    if (res.needsManualExpiry || finalExpiry == null) {
      final picked = await _showExpiryAndOcrSheet(
        product: product,
        initialZone: finalZone,
        suggestedDate:
            finalExpiry ??
            DateTime.now().add(
              Duration(days: product.shelfDaysForZone(finalZone)),
            ),
      );
      if (picked == null || !mounted) return;
      finalExpiry = picked.$1;
      finalZone = picked.$2;
    }

    await _commitOrEnqueue(
      _QueuedScanItem(
        product: product,
        zone: finalZone,
        expiresAt: finalExpiry,
        weightGrams: res.weightGrams,
        serialCode: res.serialCode,
        hasChestnyZnak: res.chestnyZnakVerified,
      ),
      scanRequest: scanRequest,
    );
  }

  Future<void> _commitOrEnqueue(
    _QueuedScanItem item, {
    FoodScanRequest? scanRequest,
  }) async {
    if (!_isCurrentRequest(scanRequest)) return;
    if (_conveyorMode || scanRequest != null) {
      setState(() {
        _conveyorQueue.add(item);
        _trayExpanded = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(
            'В пакете: ${item.product.title} (до ${OxwaldColors.formatNumericDate(item.expiresAt)})',
          ),
        ),
      );
    } else {
      await widget.repo.addUnit(
        product: item.product,
        storageZone: item.zone,
        sealedExpiresAt: item.expiresAt,
        weightGrams: item.weightGrams,
        serialCode: item.serialCode,
        hasChestnyZnak: item.hasChestnyZnak,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '✓ Добавлено: ${item.product.title} → ${item.zone.titleRu}',
            ),
          ),
        );
      }
    }
  }

  Future<void> _flushConveyorQueue() async {
    if (_flushingConveyor || _conveyorQueue.isEmpty) return;
    final items = List<_QueuedScanItem>.from(_conveyorQueue);
    setState(() => _flushingConveyor = true);

    try {
      await widget.repo.addUnits(
        items
            .map(
              (item) => LocalUnitInput(
                product: item.product,
                storageZone: item.zone,
                sealedExpiresAt: item.expiresAt,
                weightGrams: item.weightGrams,
                serialCode: item.serialCode,
                hasChestnyZnak: item.hasChestnyZnak,
              ),
            )
            .toList(),
      );
      if (!mounted) return;
      setState(() {
        _conveyorQueue.removeWhere((item) => items.contains(item));
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✓ Разложено по зонам: ${items.length} позиций'),
        ),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Не удалось разложить пакет: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _flushingConveyor = false);
    }
  }

  Future<void> _fallbackFromChestnyZnak() async {
    final pending = _pendingChestnyZnak;
    if (pending == null) return;
    setState(() => _pendingChestnyZnak = null);
    final prod = pending.product;
    if (prod == null) return;
    final picked = await _showExpiryAndOcrSheet(
      product: prod,
      initialZone: pending.suggestedZone,
      suggestedDate:
          pending.suggestedExpiresAt ??
          DateTime.now().add(
            Duration(days: prod.shelfDaysForZone(pending.suggestedZone)),
          ),
    );
    if (picked == null || !mounted) return;
    await _commitOrEnqueue(
      _QueuedScanItem(
        product: prod,
        zone: picked.$2,
        expiresAt: picked.$1,
        hasChestnyZnak: false,
      ),
    );
  }

  Future<CatalogProductModel?> _showWeightedBindSheet({
    required String pluPrefix,
    required int weightGrams,
  }) async {
    final weightedProducts = widget.repo.catalogProducts
        .where((p) => p.isWeighted)
        .toList();
    String search = '';

    return showModalBottomSheet<CatalogProductModel>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final filtered = weightedProducts
              .where(
                (p) =>
                    search.isEmpty ||
                    p.title.toLowerCase().contains(search.toLowerCase()),
              )
              .toList();

          return Padding(
            padding: EdgeInsets.fromLTRB(
              18,
              16,
              18,
              MediaQuery.of(ctx).viewInsets.bottom + 20,
            ),
            child: SizedBox(
              height: 460,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Привязка весового штрихкода',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'PLU: $pluPrefix • Вес: $weightGrams г. Запомним один раз — дальше будет автоматически!',
                    style: const TextStyle(
                      fontSize: 13,
                      color: OxwaldColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    onChanged: (v) => setModalState(() => search = v),
                    decoration: const InputDecoration(
                      hintText: 'Найти весовой продукт...',
                      prefixIcon: Icon(Icons.search_rounded),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (ctx, i) {
                        final p = filtered[i];
                        return ListTile(
                          title: Text(p.displayName),
                          subtitle: Text(p.categoryTitleRu),
                          trailing: const Icon(
                            Icons.link_rounded,
                            color: OxwaldColors.mintCyan,
                          ),
                          onTap: () async {
                            await widget.repo.bindWeightedCode(
                              pluPrefix: pluPrefix,
                              productId: p.id,
                            );
                            if (ctx.mounted) Navigator.of(ctx).pop(p);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<CatalogProductModel?> _showCreateProductSheet({
    required String gtin,
  }) async {
    final titleCtrl = TextEditingController();
    final brandCtrl = TextEditingController();
    final cats = widget.repo.categories.isNotEmpty
        ? widget.repo.categories
        : LocalDb.defaultCategories;
    CategoryModel selectedCategory = cats.first;
    String? titleError;

    return showModalBottomSheet<CatalogProductModel>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            18,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Новый продукт в каталоге',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              if (gtin.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    'Штрихкод: $gtin',
                    style: const TextStyle(
                      fontSize: 12,
                      fontFamily: 'monospace',
                      color: OxwaldColors.mintCyan,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              TextField(
                controller: titleCtrl,
                autofocus: true,
                onChanged: (_) {
                  if (titleError != null) {
                    setModalState(() => titleError = null);
                  }
                },
                decoration: InputDecoration(
                  labelText: 'Название продукта',
                  errorText: titleError,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: brandCtrl,
                decoration: const InputDecoration(
                  labelText: 'Бренд (необязательно)',
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<CategoryModel>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(labelText: 'Категория'),
                items: cats
                    .map(
                      (c) => DropdownMenuItem(value: c, child: Text(c.titleRu)),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setModalState(() => selectedCategory = v);
                },
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () async {
                  if (!isValidProductTitle(titleCtrl.text)) {
                    setModalState(() {
                      titleError = 'Введите название, а не только цифры';
                    });
                    return;
                  }
                  final created = await widget.repo.createLocalProduct(
                    title: titleCtrl.text.trim(),
                    brand: brandCtrl.text.trim(),
                    gtin: gtin,
                    category: selectedCategory,
                  );
                  if (ctx.mounted) Navigator.of(ctx).pop(created);
                },
                child: const Text('Сохранить и продолжить'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<(DateTime, StorageZoneType)?> _showExpiryAndOcrSheet({
    required CatalogProductModel product,
    required StorageZoneType initialZone,
    required DateTime suggestedDate,
  }) async {
    DateTime selectedDate = suggestedDate;
    StorageZoneType selectedZone = initialZone;
    String? ocrMessage;
    bool ocrBusy = false;

    return showModalBottomSheet<(DateTime, StorageZoneType)>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            18,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                product.displayName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Укажите срок годности с упаковки или распознайте его камерой (on-device OCR)',
                style: TextStyle(
                  fontSize: 12,
                  color: OxwaldColors.textSecondary,
                ),
              ),
              const SizedBox(height: 14),

              // On-device ML Kit CPU OCR button
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: OxwaldColors.mintCyan),
                  foregroundColor: OxwaldColors.mintCyan,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                onPressed: ocrBusy
                    ? null
                    : () async {
                        setModalState(() {
                          ocrBusy = true;
                          ocrMessage = null;
                        });
                        try {
                          final picker = ImagePicker();
                          final photo = await picker.pickImage(
                            source: ImageSource.camera,
                            imageQuality: 88,
                            maxWidth: 1600,
                          );
                          if (photo == null) {
                            setModalState(() => ocrBusy = false);
                            return;
                          }
                          final inputImage = InputImage.fromFilePath(
                            photo.path,
                          );
                          final recognizer = TextRecognizer(
                            script: TextRecognitionScript.latin,
                          );
                          try {
                            final recognized = await recognizer.processImage(
                              inputImage,
                            );
                            final parsed = DateOcrParser.parse(recognized.text);
                            if (parsed != null) {
                              setModalState(() {
                                selectedDate = parsed.expiryDate;
                                ocrMessage =
                                    '✓ OCR: ${OxwaldColors.formatNumericDate(parsed.expiryDate)} (${parsed.explanation})';
                              });
                            } else {
                              setModalState(() {
                                ocrMessage =
                                    'Не удалось найти дату на фото. Выберите дату вручную ниже.';
                              });
                            }
                          } finally {
                            await recognizer.close();
                          }
                        } catch (e) {
                          setModalState(() => ocrMessage = 'Ошибка OCR: $e');
                        } finally {
                          setModalState(() => ocrBusy = false);
                        }
                      },
                icon: ocrBusy
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: OxwaldColors.mintCyan,
                        ),
                      )
                    : const Icon(Icons.camera_alt_rounded),
                label: const Text('📷 Считать дату с упаковки'),
              ),

              if (ocrMessage != null) ...[
                const SizedBox(height: 8),
                Text(
                  ocrMessage!,
                  style: TextStyle(
                    fontSize: 12,
                    color: ocrMessage!.startsWith('✓')
                        ? OxwaldColors.mintCyan
                        : OxwaldColors.amberWarning,
                  ),
                ),
              ],

              const SizedBox(height: 12),

              // Date picker row
              ListTile(
                tileColor: OxwaldColors.surfaceElevated,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                leading: const Icon(
                  Icons.event_rounded,
                  color: OxwaldColors.electricBlue,
                ),
                title: const Text('Годен до'),
                subtitle: Text(
                  OxwaldColors.formatShortDateRu(selectedDate),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: OxwaldColors.textPrimary,
                  ),
                ),
                trailing: const Text(
                  'Изменить',
                  style: TextStyle(
                    color: OxwaldColors.electricBlue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: ctx,
                    initialDate: selectedDate,
                    firstDate: DateTime.now().subtract(const Duration(days: 7)),
                    lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
                  );
                  if (picked != null) {
                    setModalState(
                      () => selectedDate = DateTime(
                        picked.year,
                        picked.month,
                        picked.day,
                        23,
                        59,
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 10),

              // Quick offset pills
              Wrap(
                spacing: 8,
                children: [3, 7, 14, 30].map((days) {
                  return ActionChip(
                    label: Text('+$daysд'),
                    onPressed: () => setModalState(
                      () => selectedDate = DateTime.now().add(
                        Duration(days: days),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),

              SegmentedButton<StorageZoneType>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(
                    value: StorageZoneType.fridge,
                    label: Text('Холод.'),
                  ),
                  ButtonSegment(
                    value: StorageZoneType.pantry,
                    label: Text('Полка'),
                  ),
                  ButtonSegment(
                    value: StorageZoneType.freezer,
                    label: Text('Мороз.'),
                  ),
                ],
                selected: {selectedZone},
                onSelectionChanged: (s) =>
                    setModalState(() => selectedZone = s.first),
              ),
              const SizedBox(height: 16),

              FilledButton.icon(
                onPressed: () =>
                    Navigator.of(ctx).pop((selectedDate, selectedZone)),
                icon: const Icon(Icons.check_rounded),
                label: Text(
                  _conveyorMode ? 'Добавить в пакет' : 'Добавить в запасы',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showManualCodeDialog() async {
    final ctrl = TextEditingController();
    final raw = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ввести штрихкод вручную'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'EAN-13, весовой 20... или GS1 DataMatrix',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(ctrl.text.trim()),
            child: const Text('Проверить'),
          ),
        ],
      ),
    );
    if (raw != null && raw.isNotEmpty) {
      await _handleBarcode(raw, isUserInitiated: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Live Camera Viewfinder
        Positioned.fill(
          child:
              widget.cameraBuilder?.call(context, _handleBarcode) ??
              MobileScanner(
                controller: _scannerController,
                onDetect: (capture) {
                  final raw = capture.barcodes.firstOrNull?.rawValue;
                  if (raw != null && raw.isNotEmpty) {
                    _handleBarcode(raw);
                  }
                },
                errorBuilder: (context, error, child) => Container(
                  color: OxwaldColors.background,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.videocam_off_rounded,
                        size: 48,
                        color: OxwaldColors.textSecondary,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Камера недоступна или не выдано разрешение',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _showManualCodeDialog,
                        icon: const Icon(Icons.keyboard_rounded),
                        label: const Text('Ввести штрихкод вручную'),
                      ),
                    ],
                  ),
                ),
              ),
        ),

        // Center Reticle Frame
        IgnorePointer(
          child: Center(
            child: Container(
              width: 248,
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _pendingChestnyZnak != null
                      ? OxwaldColors.mintCyan
                      : OxwaldColors.electricBlue,
                  width: 2.5,
                ),
              ),
            ),
          ),
        ),

        // Top Controls Bar (Conveyor mode toggle, torch, manual code)
        Positioned(
          top: 12,
          left: 14,
          right: 14,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: OxwaldColors.background.withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: OxwaldColors.borderViolet),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.shopping_bag_rounded,
                      color: OxwaldColors.mintCyan,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Разбор пакета',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    Switch(
                      value: _conveyorMode,
                      onChanged: (v) => setState(() => _conveyorMode = v),
                    ),
                    IconButton(
                      tooltip: 'Фонарик',
                      icon: Icon(
                        _torchOn
                            ? Icons.flash_on_rounded
                            : Icons.flash_off_rounded,
                        color: _torchOn
                            ? OxwaldColors.amberWarning
                            : OxwaldColors.textSecondary,
                      ),
                      onPressed: () {
                        _scannerController.toggleTorch();
                        setState(() => _torchOn = !_torchOn);
                      },
                    ),
                    IconButton(
                      tooltip: 'Ввести вручную',
                      icon: const Icon(
                        Icons.keyboard_rounded,
                        color: OxwaldColors.textPrimary,
                      ),
                      onPressed: _showManualCodeDialog,
                    ),
                  ],
                ),
              ),

              // Chestny Znak Step-Up Banner
              if (_pendingChestnyZnak != null) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: OxwaldColors.surface.withValues(alpha: 0.96),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: OxwaldColors.mintCyan,
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.qr_code_2_rounded,
                            color: OxwaldColors.mintCyan,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _pendingChestnyZnak!.product?.title ??
                                  'Маркированный товар',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.close_rounded, size: 18),
                            onPressed: () =>
                                setState(() => _pendingChestnyZnak = null),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Для этого продукта нужен Честный ЗНАК — наведите на квадратный DataMatrix',
                        style: TextStyle(
                          fontSize: 12,
                          color: OxwaldColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: _fallbackFromChestnyZnak,
                          icon: const Icon(
                            Icons.edit_calendar_rounded,
                            size: 16,
                          ),
                          label: const Text('Код стёрт → ввести вручную'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),

        // Bottom Collapsible Conveyor Tray
        if (_conveyorMode)
          Positioned(
            left: 14,
            right: 14,
            bottom: 14,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: OxwaldColors.surface.withValues(alpha: 0.96),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: OxwaldColors.borderViolet),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () => setState(() => _trayExpanded = !_trayExpanded),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.inventory_2_rounded,
                          color: OxwaldColors.primaryVioletSoft,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'В пакете: ${_conveyorQueue.length} шт.',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        Icon(
                          _trayExpanded
                              ? Icons.keyboard_arrow_down_rounded
                              : Icons.keyboard_arrow_up_rounded,
                          color: OxwaldColors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                  if (_trayExpanded && _conveyorQueue.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 140),
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: _conveyorQueue.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (ctx, i) {
                          final item = _conveyorQueue[i];
                          return ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              item.product.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              '${item.zone.titleRu} • до ${OxwaldColors.formatNumericDate(item.expiresAt)}'
                              '${item.hasChestnyZnak ? ' • ЧЗ ✓' : ''}',
                              style: const TextStyle(
                                fontSize: 11,
                                color: OxwaldColors.textMuted,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.close_rounded, size: 16),
                              onPressed: () =>
                                  setState(() => _conveyorQueue.removeAt(i)),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        key: const Key('flush-conveyor'),
                        style: FilledButton.styleFrom(
                          backgroundColor: OxwaldColors.mintCyan,
                          foregroundColor: const Color(0xFF06201D),
                        ),
                        onPressed: _flushingConveyor
                            ? null
                            : _flushConveyorQueue,
                        icon: _flushingConveyor
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.done_all_rounded),
                        label: Text(
                          _flushingConveyor
                              ? 'Раскладываем…'
                              : 'Разложить всё по зонам',
                        ),
                      ),
                    ),
                  ] else if (_trayExpanded)
                    const Padding(
                      padding: EdgeInsets.only(top: 6),
                      child: Text(
                        'Сканируйте товары подряд: EAN-13, Честный ЗНАК или весовые 20–29',
                        style: TextStyle(
                          fontSize: 12,
                          color: OxwaldColors.textMuted,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
