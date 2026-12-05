import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:oxwald_design/oxwald_design.dart' as design;
import 'package:qr_flutter/qr_flutter.dart';

import 'package:oxwaldfood/core/theme/oxwald_theme.dart';
import 'package:oxwaldfood/data/repository/food_repository.dart';
import 'package:oxwaldfood/ecosystem/food_account.dart';

class AuthScreen extends StatefulWidget {
  final FoodRepository repo;

  const AuthScreen({super.key, required this.repo});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  final _totpController = TextEditingController();
  String? _validationError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && widget.repo.account.canOfferSavedCredential) {
        unawaited(widget.repo.account.tryAvailableCredential());
      }
    });
  }

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    _totpController.dispose();
    super.dispose();
  }

  void _clearValidation([String? _]) {
    if (_validationError != null) {
      setState(() => _validationError = null);
    }
  }

  void _cancel() {
    _passwordController.clear();
    _totpController.clear();
    _clearValidation();
    widget.repo.cancelSignIn();
  }

  Future<void> _submitPassword() async {
    final account = widget.repo.account;
    if (account.busy) return;
    final identifier = _identifierController.text.trim();
    final password = _passwordController.text;
    final totp = _totpController.text.replaceAll(RegExp(r'\s+'), '');
    if (identifier.isEmpty || password.isEmpty) {
      setState(() => _validationError = 'Введите логин или email и пароль');
      return;
    }
    if (account.needsTotp && !RegExp(r'^\d{6}$').hasMatch(totp)) {
      setState(() => _validationError = 'Введите шестизначный код');
      return;
    }
    _clearValidation();
    FocusScope.of(context).unfocus();
    await widget.repo.signInWithPassword(
      identifier,
      password,
      totp: account.needsTotp ? totp : null,
    );
    if (!mounted) return;
    _totpController.clear();
    if (!account.needsTotp) _passwordController.clear();
  }

  Future<void> _submitPasskey() async {
    if (widget.repo.account.busy) return;
    _clearValidation();
    FocusScope.of(context).unfocus();
    final identifier = _identifierController.text.trim();
    await widget.repo.signInWithPasskey(
      identifier: identifier.isEmpty ? null : identifier,
    );
  }

  Future<void> _submitBroker({bool qrOnly = false}) async {
    if (widget.repo.account.busy) return;
    _clearValidation();
    FocusScope.of(context).unfocus();
    await widget.repo.signIn(qrOnly: qrOnly);
  }

  Widget _passwordForm(FoodAccount account) {
    final needsTotp = account.needsTotp;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (needsTotp)
          TextField(
            key: const Key('auth-totp-field'),
            controller: _totpController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.go,
            autofocus: true,
            enabled: !account.busy,
            maxLength: 6,
            onChanged: _clearValidation,
            onSubmitted: (_) => unawaited(_submitPassword()),
            decoration: const InputDecoration(
              labelText: 'Код двухфакторной защиты',
              hintText: '6 цифр',
              counterText: '',
              prefixIcon: Icon(Icons.pin_outlined),
            ),
          )
        else ...[
          TextField(
            key: const Key('auth-identifier-field'),
            controller: _identifierController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            enabled: !account.busy,
            onChanged: _clearValidation,
            decoration: const InputDecoration(
              labelText: 'Логин или email',
              prefixIcon: Icon(Icons.alternate_email_rounded),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            key: const Key('auth-password-field'),
            controller: _passwordController,
            obscureText: true,
            textInputAction: TextInputAction.go,
            enabled: !account.busy,
            onChanged: _clearValidation,
            onSubmitted: (_) => unawaited(_submitPassword()),
            decoration: const InputDecoration(
              labelText: 'Пароль',
              prefixIcon: Icon(Icons.lock_outline_rounded),
            ),
          ),
        ],
        const SizedBox(height: 12),
        FilledButton.icon(
          key: const Key('auth-password-submit'),
          onPressed: account.busy ? null : _submitPassword,
          icon: const Icon(Icons.login_rounded),
          label: Text(needsTotp ? 'Подтвердить код' : 'Войти с паролем'),
        ),
        if (!needsTotp) ...[
          TextButton.icon(
            key: const Key('auth-passkey-button'),
            onPressed: account.busy ? null : _submitPasskey,
            icon: const Icon(Icons.key_rounded),
            label: const Text('Войти с ключом доступа'),
          ),
          TextButton.icon(
            key: const Key('auth-qr-button'),
            onPressed: account.busy ? null : () => _submitBroker(qrOnly: true),
            icon: const Icon(Icons.qr_code_2_rounded),
            label: const Text('Войти по QR-коду с другого устройства'),
          ),
        ],
        if (needsTotp || account.busy)
          TextButton(onPressed: _cancel, child: const Text('Отмена')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return OxwaldDesignScope(
      child: design.OxwaldScaffold(
        destinations: const [],
        selectedIndex: 0,
        onDestinationSelected: (_) {},
        showBgGlow: false,
        body: Material(
          type: MaterialType.transparency,
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: AnimatedBuilder(
                    animation: widget.repo.account,
                    builder: (context, _) {
                      final account = widget.repo.account;
                      final grant = account.grant;
                      final error = _validationError ?? account.error;
                      final passkeyStatus = switch (account.passkeyStage) {
                        FoodPasskeyStage.requesting =>
                          'Запрашиваем проверку ключа',
                        FoodPasskeyStage.choosing =>
                          'Подтвердите выбор ключа в Android',
                        FoodPasskeyStage.confirming =>
                          'Проверяем ответ ключа в OxwaldPass',
                        FoodPasskeyStage.waitingForToken =>
                          'Ключ подтверждён. Получаем сеанс',
                        FoodPasskeyStage.openingSession =>
                          'Открываем сеанс OxwaldPass',
                        null => null,
                      };
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  OxwaldColors.primaryViolet.withValues(
                                    alpha: 0.35,
                                  ),
                                  OxwaldColors.electricBlue.withValues(
                                    alpha: 0.2,
                                  ),
                                  OxwaldColors.surface,
                                ],
                              ),
                              border: Border.all(
                                color: OxwaldColors.borderViolet,
                              ),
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
                          design.OxwaldCard(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (grant == null) ...[
                                  if (account.busy) ...[
                                    const LinearProgressIndicator(),
                                    if (passkeyStatus != null)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 10),
                                        child: Semantics(
                                          liveRegion: true,
                                          child: Text(
                                            passkeyStatus,
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                    const SizedBox(height: 12),
                                  ],
                                  if (!account.needsTotp) ...[
                                    design.OxwaldSsoButton(
                                      key: const Key('auth-sso-button'),
                                      label: 'Войти через OxwaldPass',
                                      isLoading:
                                          account.busy &&
                                          account.passkeyStage == null,
                                      onPressed: account.busy
                                          ? null
                                          : _submitBroker,
                                    ),
                                    const SizedBox(height: 18),
                                    const Text(
                                      'Или используйте другой способ',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: OxwaldColors.textSecondary,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                  ],
                                  _passwordForm(account),
                                ] else ...[
                                  const Text(
                                    'Подтвердите новый вход и сверьте код',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Center(
                                    child: Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: QrImageView(
                                        data: grant.url.toString(),
                                        size: 176,
                                        backgroundColor: Colors.white,
                                        semanticsLabel:
                                            'QR-код подтверждения входа',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  SelectableText(
                                    grant.userCode,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.5,
                                      color: OxwaldColors.mintCyan,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    grant.url.toString(),
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: OxwaldColors.textMuted,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  OutlinedButton.icon(
                                    key: const Key('auth-grant-cancel'),
                                    onPressed: _cancel,
                                    icon: const Icon(Icons.close_rounded),
                                    label: const Text('Отмена'),
                                  ),
                                ],
                                if (error != null) ...[
                                  const SizedBox(height: 12),
                                  Semantics(
                                    liveRegion: true,
                                    child: Container(
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: OxwaldColors.roseUrgent
                                            .withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: OxwaldColors.roseUrgent
                                              .withValues(alpha: 0.4),
                                        ),
                                      ),
                                      child: Text(
                                        error,
                                        style: const TextStyle(
                                          color: OxwaldColors.roseUrgent,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          OutlinedButton.icon(
                            onPressed: account.busy
                                ? null
                                : () => widget.repo.continueOffline(),
                            icon: const Icon(
                              Icons.offline_bolt_rounded,
                              color: OxwaldColors.mintCyan,
                            ),
                            label: const Text('Продолжить локально (оффлайн)'),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
