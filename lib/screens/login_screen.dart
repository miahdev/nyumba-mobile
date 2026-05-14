import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/auth_visual.dart';
import '../navigation/app_session.dart';
import '../theme/app_theme.dart';
import 'signup_screen.dart';

/// Palette proche de la maquette (teal + bleu vif).
abstract final class _LoginPalette {
  static const Color teal = Color(0xFF00897B);
  static const Color tealDeep = Color(0xFF00695C);
  static const Color blueButton = Color(0xFF1E88E5);
  static const Color blueBorder = Color(0xFF42A5F5);
  static const Color linkBlue = Color(0xFF1565C0);
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.enableHeaderHero = true});

  final bool enableHeaderHero;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _identifiant = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _remember = false;

  static const _fieldRadius = BorderRadius.all(Radius.circular(12));

  @override
  void dispose() {
    _identifiant.dispose();
    _password.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration({
    required String hint,
    bool obscureToggle = false,
  }) {
    const borderSide = BorderSide(color: _LoginPalette.blueBorder, width: 1.2);
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: AppColors.hint.withValues(alpha: 0.85), fontSize: 15),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
      border: const OutlineInputBorder(
        borderRadius: _fieldRadius,
        borderSide: borderSide,
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: _fieldRadius,
        borderSide: borderSide,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: _fieldRadius,
        borderSide: const BorderSide(color: _LoginPalette.blueButton, width: 1.8),
      ),
      suffixIcon: obscureToggle
          ? IconButton(
              onPressed: () => setState(() => _obscure = !_obscure),
              icon: Icon(
                _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                color: AppColors.subtitle,
                size: 22,
              ),
            )
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    final w = MediaQuery.sizeOf(context).width;
    // Bandeau photo large comme sur la maquette (~40–44 %).
    final headerH = (h * 0.42).clamp(268.0, 380.0);
    const sheetOverlap = 52.0;
    const sheetTopRadius = 40.0;

    Widget headerImage = Image.asset(
      AuthVisual.headerBackgroundAsset,
      fit: BoxFit.cover,
      alignment: const Alignment(0, -0.15),
      width: w,
      height: headerH,
    );

    if (widget.enableHeaderHero) {
      headerImage = Hero(
        tag: AuthVisual.headerImageHeroTag,
        child: Material(
          type: MaterialType.transparency,
          child: headerImage,
        ),
      );
    } else {
      headerImage = Material(
        type: MaterialType.transparency,
        child: headerImage,
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          clipBehavior: Clip.none,
          fit: StackFit.expand,
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: headerH,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned.fill(child: headerImage),
                  // Voile teal type fond unifié sur la maquette.
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            _LoginPalette.teal.withValues(alpha: 0.45),
                            _LoginPalette.tealDeep.withValues(alpha: 0.78),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(10, 6, 16, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Material(
                            elevation: 4,
                            shadowColor: Colors.black26,
                            color: Colors.white,
                            shape: const CircleBorder(),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => Navigator.of(context).maybePop(),
                              child: const SizedBox(
                                width: 44,
                                height: 44,
                                child: Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: AppColors.title,
                                  size: 18,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Text(
                                      'NYumba',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 32,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.5,
                                        height: 1.1,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      'Je gère ma maison avec Nyumba.',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white.withValues(alpha: 0.95),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        height: 1.35,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Connectez-vous à votre compte',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white.withValues(alpha: 0.88),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        height: 1.35,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: headerH - sheetOverlap,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(sheetTopRadius),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.14),
                      blurRadius: 28,
                      offset: const Offset(0, -8),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(26, 32, 26, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Identifiant',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                color: AppColors.title,
                              ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _identifiant,
                          keyboardType: TextInputType.emailAddress,
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.title,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: _fieldDecoration(hint: 'mokuba'),
                        ),
                        const SizedBox(height: 22),
                        Text(
                          'Mot de passe',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                color: AppColors.title,
                              ),
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _password,
                          obscureText: _obscure,
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.title,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: _fieldDecoration(
                            hint: '•••',
                            obscureToggle: true,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Theme(
                          data: Theme.of(context).copyWith(
                            checkboxTheme: CheckboxThemeData(
                              fillColor: WidgetStateProperty.resolveWith((states) {
                                if (states.contains(WidgetState.selected)) {
                                  return _LoginPalette.blueButton;
                                }
                                return null;
                              }),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Checkbox(
                                value: _remember,
                                onChanged: (v) =>
                                    setState(() => _remember = v ?? false),
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                visualDensity: VisualDensity.compact,
                              ),
                              const Expanded(
                                child: Text(
                                  'Se souvenir de moi',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.title,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Mot de passe oublié : à brancher',
                                      ),
                                    ),
                                  );
                                },
                                style: TextButton.styleFrom(
                                  foregroundColor: _LoginPalette.linkBlue,
                                  padding: const EdgeInsets.only(left: 4),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Text(
                                  'Mot de passe oublié ?',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: FilledButton(
                            onPressed: () => openLandlordApp(context),
                            style: FilledButton.styleFrom(
                              backgroundColor: _LoginPalette.blueButton,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              'SE CONNECTER',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.1,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Center(
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                'Besoin d’aide ? ',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppColors.subtitle,
                                      fontSize: 14,
                                    ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Support : à brancher'),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Contacter le support',
                                  style: TextStyle(
                                    color: _LoginPalette.linkBlue,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        Center(
                          child: TextButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => const SignUpScreen(),
                                ),
                              );
                            },
                            child: Text(
                              'Pas encore de compte ? S’inscrire',
                              style: TextStyle(
                                color: AppColors.subtitle.withValues(alpha: 0.9),
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Route<void> buildAnimatedLoginRoute() {
  return PageRouteBuilder<void>(
    transitionDuration: const Duration(milliseconds: 520),
    reverseTransitionDuration: const Duration(milliseconds: 380),
    pageBuilder: (context, animation, secondaryAnimation) {
      return const LoginScreen(enableHeaderHero: true);
    },
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.03),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}
