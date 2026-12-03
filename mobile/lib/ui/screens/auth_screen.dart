import 'package:material_ui/material_ui.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';

class AuthScreen extends StatefulWidget {
  final FoodRepository repo;

  const AuthScreen({super.key, required this.repo});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _passwordController = TextEditingController();
  final _deviceNameController = TextEditingController(text: 'Мой Android');
  final _pairingCodeController = TextEditingController();
  late final TextEditingController _hostController;
  late final TextEditingController _portController;

  bool _useTls = true;
  bool _obscurePassword = true;
  bool _loading = false;
  bool _showQrScanner = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _hostController = TextEditingController(text: widget.repo.grpc.host);
    _portController = TextEditingController(text: widget.repo.grpc.port.toString());
    _useTls = widget.repo.grpc.useTls;
  }

  @override
  void dispose() {
    _tabController.dispose();
    _passwordController.dispose();
    _deviceNameController.dispose();
    _pairingCodeController.dispose();
    _hostController.dispose();
    _portController.dispose();
    super.dispose();
  }

  Future<void> _saveServerIfChanged() async {
    final host = _hostController.text.trim();
    final port = int.tryParse(_portController.text.trim()) ?? 443;
    if (host != widget.repo.grpc.host ||
        port != widget.repo.grpc.port ||
        _useTls != widget.repo.grpc.useTls) {
      await widget.repo.updateServerConfig(host: host, port: port, useTls: _useTls);
    }
  }

  Future<void> _loginWithPassword() async {
    final pwd = _passwordController.text;
    if (pwd.isEmpty) {
      setState(() => _error = 'Введите мастер-пароль');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await _saveServerIfChanged();
      await widget.repo.loginWithPassword(
        pwd,
        deviceName: _deviceNameController.text.trim().isEmpty
            ? 'Android'
            : _deviceNameController.text.trim(),
      );
    } catch (e) {
      setState(() => _error = 'Не удалось войти: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _pairWithCode([String? scannedCode]) async {
    final raw = (scannedCode ?? _pairingCodeController.text).trim();
    if (raw.isEmpty) {
      setState(() => _error = 'Введите или отсканируйте код привязки');
      return;
    }
    // Support either raw pairing code or URI oxwaldfood://pair?code=XXXX
    String code = raw;
    if (raw.startsWith('oxwaldfood://')) {
      final uri = Uri.tryParse(raw);
      code = uri?.queryParameters['code'] ?? raw;
      final hostParam = uri?.queryParameters['host'];
      if (hostParam != null && hostParam.isNotEmpty) {
        _hostController.text = hostParam;
      }
    }

    setState(() {
      _loading = true;
      _error = null;
      _showQrScanner = false;
    });
    try {
      await _saveServerIfChanged();
      await widget.repo.pairWithCode(
        code,
        deviceName: _deviceNameController.text.trim().isEmpty
            ? 'Android'
            : _deviceNameController.text.trim(),
      );
    } catch (e) {
      setState(() => _error = 'Ошибка привязки устройства: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo & Brand Header
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          OxwaldColors.primaryViolet.withValues(alpha: 0.35),
                          OxwaldColors.electricBlue.withValues(alpha: 0.2),
                          OxwaldColors.surface,
                        ],
                      ),
                      border: Border.all(color: OxwaldColors.borderViolet),
                    ),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.asset(
                            'assets/icon/oxwaldfood_logo.png',
                            width: 72,
                            height: 72,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'OxwaldFood',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.6,
                            color: OxwaldColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Умный контроль свежести, Честный ЗНАК и списки покупок',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: OxwaldColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Tabs: Master Password / QR Pairing
                  Container(
                    decoration: BoxDecoration(
                      color: OxwaldColors.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: OxwaldColors.borderViolet),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: OxwaldColors.background,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TabBar(
                            controller: _tabController,
                            indicatorSize: TabBarIndicatorSize.tab,
                            dividerColor: Colors.transparent,
                            indicator: BoxDecoration(
                              color: OxwaldColors.primaryViolet,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            labelColor: Colors.white,
                            unselectedLabelColor: OxwaldColors.textSecondary,
                            tabs: const [
                              Tab(text: 'Мастер-пароль'),
                              Tab(text: 'QR-привязка'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _deviceNameController,
                          decoration: const InputDecoration(
                            labelText: 'Название устройства',
                            prefixIcon: Icon(Icons.smartphone_rounded),
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: _showQrScanner ? 310 : 165,
                          child: TabBarView(
                            controller: _tabController,
                            children: [
                              // Tab 1: Password Login
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  TextField(
                                    controller: _passwordController,
                                    obscureText: _obscurePassword,
                                    onSubmitted: (_) => _loginWithPassword(),
                                    decoration: InputDecoration(
                                      labelText: 'Мастер-пароль oxwald.ru',
                                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          _obscurePassword
                                              ? Icons.visibility_rounded
                                              : Icons.visibility_off_rounded,
                                        ),
                                        onPressed: () => setState(
                                          () => _obscurePassword = !_obscurePassword,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  FilledButton.icon(
                                    onPressed: _loading ? null : _loginWithPassword,
                                    icon: _loading
                                        ? const SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                        : const Icon(Icons.login_rounded),
                                    label: const Text('Войти на сервер'),
                                  ),
                                ],
                              ),

                              // Tab 2: QR Pairing
                              SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    if (_showQrScanner) ...[
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(14),
                                        child: SizedBox(
                                          height: 185,
                                          child: MobileScanner(
                                            onDetect: (capture) {
                                              final code = capture.barcodes.firstOrNull?.rawValue;
                                              if (code != null && code.isNotEmpty) {
                                                _pairingCodeController.text = code;
                                                _pairWithCode(code);
                                              }
                                            },
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      TextButton(
                                        onPressed: () => setState(() => _showQrScanner = false),
                                        child: const Text('Закрыть камеру'),
                                      ),
                                    ] else ...[
                                      TextField(
                                        controller: _pairingCodeController,
                                        decoration: InputDecoration(
                                          labelText: 'Код привязки с другого устройства',
                                          prefixIcon: const Icon(Icons.qr_code_2_rounded),
                                          suffixIcon: IconButton(
                                            tooltip: 'Сканировать QR',
                                            icon: const Icon(
                                              Icons.qr_code_scanner_rounded,
                                              color: OxwaldColors.mintCyan,
                                            ),
                                            onPressed: () => setState(() => _showQrScanner = true),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      FilledButton.icon(
                                        onPressed: _loading ? null : () => _pairWithCode(),
                                        icon: const Icon(Icons.link_rounded),
                                        label: const Text('Привязать устройство'),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (_error != null) ...[
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: OxwaldColors.roseUrgent.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: OxwaldColors.roseUrgent.withValues(alpha: 0.4),
                              ),
                            ),
                            child: Text(
                              _error!,
                              style: const TextStyle(
                                color: OxwaldColors.roseUrgent,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Server settings expander
                  Card(
                    child: ExpansionTile(
                      shape: const Border(),
                      leading: const Icon(Icons.dns_rounded, color: OxwaldColors.textSecondary),
                      title: const Text(
                        'Настройки сервера',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        '${_hostController.text}:${_portController.text} (${_useTls ? 'TLS' : 'без TLS'})',
                        style: const TextStyle(fontSize: 12, color: OxwaldColors.textMuted),
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      children: [
                        TextField(
                          controller: _hostController,
                          decoration: const InputDecoration(labelText: 'Хост (например oxwald.ru)'),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _portController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(labelText: 'Порт'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Row(
                              children: [
                                const Text('TLS'),
                                Switch(
                                  value: _useTls,
                                  onChanged: (v) => setState(() => _useTls = v),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed: _loading ? null : () => widget.repo.continueOffline(),
                    icon: const Icon(Icons.offline_bolt_rounded, color: OxwaldColors.mintCyan),
                    label: const Text('Продолжить локально (оффлайн)'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
