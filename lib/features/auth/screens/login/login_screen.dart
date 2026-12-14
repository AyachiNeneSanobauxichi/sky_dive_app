import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_animate/flutter_animate.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:lucide_icons_flutter/lucide_icons.dart";
import "package:sky_dive/core/config/index.dart";
import "package:sky_dive/core/error/index.dart";
import "package:sky_dive/core/providers/index.dart";
import "package:sky_dive/core/theme/index.dart";
import "package:sky_dive/features/auth/controllers/index.dart";
import "package:sky_dive/features/auth/domain/index.dart";
import "package:sky_dive/features/auth/widgets/index.dart";
import "package:sky_dive/l10n/app_localizations.dart";
import "package:sky_dive/shared/utils/index.dart";
import "package:sky_dive/shared/widgets/index.dart";

/// 员工登录页（对齐 CC `LoginView`）：账号 + 密码，可选生物识别，测试站另有门禁。
///
/// 成功后的跳转交给路由守卫：登录态一翻转就会离开本页，页面不自己导航。
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _gateUsernameController = TextEditingController(
    text: Env.testGateUsername,
  );
  final _gatePasswordController = TextEditingController(
    text: Env.testGatePassword,
  );
  final _passwordFocusNode = FocusNode();

  bool _isSubmitting = false;

  /// 本次提交失败的原因（就地显示，改输入时清掉）。
  String? _errorText;

  /// 门禁失败时展开门禁区；换 key 让 ExpansionTile 用新的 initiallyExpanded 重建。
  bool _expandGate = false;

  @override
  void initState() {
    super.initState();
    _prefillUsername();
  }

  /// 预填上次成功登录的账号：员工天天登录，每次重敲账号纯属浪费。
  Future<void> _prefillUsername() async {
    final remembered = await ref.read(rememberedUsernameProvider.future);
    if (!mounted || remembered == null || _usernameController.text.isNotEmpty) {
      return;
    }
    setState(() => _usernameController.text = remembered);
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _gateUsernameController.dispose();
    _gatePasswordController.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  bool get _canSubmit =>
      !_isSubmitting &&
      AuthRules.isValidUsername(_usernameController.text) &&
      _passwordController.text.isNotEmpty;

  void _onInputChanged(String _) => setState(() => _errorText = null);

  Future<void> _submit() async {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    final username = _usernameController.text.trim();
    final password = _passwordController.text;
    final next = await _signIn(username, password);
    if (next == null || !mounted) return;

    // 只有真正进入业务（不在强制改密态）才保存生物识别凭据：
    // 临时密码马上就要改掉，存下来下次必然登录失败。
    if (next is Authenticated) {
      final saved = await ref
          .read(biometricLoginControllerProvider.notifier)
          .remember(username: username, password: password);
      if (!saved && mounted) {
        SkyToast.warning(
          context,
          AppLocalizations.of(context).authBiometricSaveFailed,
        );
      }
    }
  }

  Future<void> _signInWithBiometrics() async {
    final l10n = AppLocalizations.of(context);
    FocusScope.of(context).unfocus();
    setState(() => _isSubmitting = true);
    final unlock = await ref
        .read(biometricLoginControllerProvider.notifier)
        .unlock(l10n.authBiometricReason);
    if (!mounted) return;
    switch (unlock) {
      case BiometricCancelled():
        setState(() => _isSubmitting = false);
      case BiometricUnavailable():
        setState(() {
          _isSubmitting = false;
          _errorText = l10n.authBiometricUnavailable;
        });
      case BiometricUnlocked(:final credential):
        _usernameController.text = credential.username;
        await _signIn(credential.username, credential.password);
    }
  }

  /// 共用的登录过程：成功返回新登录态，失败就地显示原因并返回 null。
  Future<AuthState?> _signIn(String username, String password) async {
    setState(() {
      _isSubmitting = true;
      _errorText = null;
    });
    try {
      final next = await ref
          .read(authControllerProvider.notifier)
          .signIn(
            username: username,
            password: password,
            gateUsername: _gateUsernameController.text,
            gatePassword: _gatePasswordController.text,
          );
      // 成功即将离开本页；密码不留在内存里的输入框中。
      _passwordController.clear();
      return next;
    } on Object catch (error) {
      if (!mounted) return null;
      HapticFeedback.mediumImpact();
      final l10n = AppLocalizations.of(context);
      setState(() {
        _isSubmitting = false;
        _errorText = localizedFailureMessage(error, l10n);
        if (error is GateRequiredFailure) _expandGate = true;
      });
      // 密码错时把焦点还给密码框，用户直接重输，不用再点一次。
      if (error is BusinessFailure) _passwordFocusNode.requestFocus();
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final biometric = ref.watch(biometricLoginControllerProvider).value;
    final gateRequired = ref.watch(testGateStoreProvider).isRequired;
    final reason = switch (ref.watch(authControllerProvider).value) {
      Unauthenticated(:final reason) => reason,
      _ => SignedOutReason.none,
    };
    final showBiometric = biometric?.canOffer ?? false;
    final biometricMatches =
        biometric?.matches(_usernameController.text) ?? false;

    return Scaffold(
      body: SkyBackground(
        intensity: _backgroundIntensity,
        child: SafeArea(
          child: Stack(
            children: <Widget>[
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: SkySemanticSpacing.screenPadding,
                    vertical: SkySpacing.s32,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: _maxFormWidth),
                    child: AutofillGroup(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          const Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: SkyBrandMark(size: SkySpacing.s64),
                          ),
                          const SizedBox(height: SkySpacing.s24),
                          Text(
                            l10n.authWelcome,
                            style: theme.textTheme.headlineMedium,
                          ),
                          const SizedBox(height: SkySpacing.s8),
                          Text(
                            l10n.authSubtitle,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: SkySpacing.s32),
                          if (reason != SignedOutReason.none) ...<Widget>[
                            AuthNotice(
                              tone: AuthNoticeTone.info,
                              message: switch (reason) {
                                SignedOutReason.sessionExpired =>
                                  l10n.authSessionExpiredNotice,
                                SignedOutReason.passwordChanged =>
                                  l10n.authPasswordChangedNotice,
                                SignedOutReason.none => "",
                              },
                            ),
                            const SizedBox(height: SkySemanticSpacing.itemGap),
                          ],
                          UsernameField(
                            controller: _usernameController,
                            hintText: l10n.authUsernameHint,
                            enabled: !_isSubmitting,
                            onChanged: _onInputChanged,
                            onSubmitted: (_) =>
                                _passwordFocusNode.requestFocus(),
                          ),
                          const SizedBox(height: SkySemanticSpacing.itemGap),
                          PasswordField(
                            controller: _passwordController,
                            focusNode: _passwordFocusNode,
                            hintText: l10n.authPasswordHint,
                            enabled: !_isSubmitting,
                            onChanged: _onInputChanged,
                            onSubmitted: (_) => _submit(),
                          ),
                          if (_errorText != null) ...<Widget>[
                            const SizedBox(height: SkySemanticSpacing.itemGap),
                            AuthNotice(message: _errorText!),
                          ],
                          const SizedBox(height: SkySpacing.s24),
                          SkyButton(
                            label: l10n.authSignIn,
                            size: SkyButtonSize.large,
                            isLoading: _isSubmitting,
                            onPressed: _canSubmit ? _submit : null,
                          ),
                          if (showBiometric) ...<Widget>[
                            const SizedBox(height: SkySemanticSpacing.itemGap),
                            SkyButton(
                              label: l10n.authBiometricSignIn,
                              icon: LucideIcons.scanFace,
                              variant: SkyButtonVariant.secondary,
                              size: SkyButtonSize.large,
                              // 账号对不上时禁用：不能用 A 保存的凭据登 B 的账号。
                              onPressed: !_isSubmitting && biometricMatches
                                  ? _signInWithBiometrics
                                  : null,
                            ),
                            if (!biometricMatches) ...<Widget>[
                              const SizedBox(height: SkySpacing.s6),
                              Text(
                                l10n.authBiometricOnlyFor(
                                  biometric?.rememberedUsername ?? "",
                                ),
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ],
                          if (gateRequired) ...<Widget>[
                            const SizedBox(height: SkySpacing.s16),
                            TestGateSection(
                              key: ValueKey<bool>(_expandGate),
                              usernameController: _gateUsernameController,
                              passwordController: _gatePasswordController,
                              enabled: !_isSubmitting,
                              initiallyExpanded: _expandGate,
                            ),
                          ],
                          if (kDebugMode) ...<Widget>[
                            const SizedBox(height: SkySpacing.s16),
                            Text(
                              l10n.authServerAddress(Env.apiBaseUrl),
                              textAlign: TextAlign.center,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ).animate().fadeIn(
                duration: SkyMotion.normal,
                curve: SkyMotion.standard,
              ),
              PositionedDirectional(
                top: SkySpacing.s4,
                end: SkySpacing.s4,
                child: IconButton(
                  tooltip: l10n.settingsLanguage,
                  onPressed: _isSubmitting
                      ? null
                      : () => showSkyLanguageSheet(context, ref),
                  icon: const Icon(LucideIcons.languages),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 登录页的星空氛围光强度。表单页压低，别和输入框抢注意力。
const double _backgroundIntensity = 0.7;

/// 表单最大宽度：平板横屏上输入框不该拉满整屏。
const double _maxFormWidth = 480;
