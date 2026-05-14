import 'package:flutter/material.dart';

import '../navigation/app_session.dart';
import '../theme/app_theme.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/nyumba_social_row.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  bool _obscure = true;
  bool _obscureConfirm = true;
  bool _remember = false;

  static const _authGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFE8E4FF),
      Color(0xFFF5F3FF),
      Color(0xFFFFFFFF),
    ],
    stops: [0.0, 0.35, 1.0],
  );

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  void _stubSocial(String name) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$name: connect OAuth (stub)')));
  }

  bool get _canSubmit {
    final email = _email.text.trim();
    final p = _password.text;
    final c = _confirmPassword.text;
    return email.contains('@') &&
        p.length >= 8 &&
        c == p;
  }

  void _onSignUp() {
    if (!_canSubmit) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Enter a valid email and matching passwords (8+ characters).',
          ),
        ),
      );
      return;
    }
    openLandlordApp(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: _authGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 12),
                const Center(child: AuthTopIllustration()),
                const SizedBox(height: 20),
                const AuthScreenHeader(
                  title: 'Create Account',
                  subtitle:
                      'Track rent, reminders, and your property in one calm place — built for modern home management.',
                ),
                const SizedBox(height: 28),
                LabeledTextField(
                  label: '',
                  hint: 'Email',
                  icon: Icons.mail_outline_rounded,
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 18),
                LabeledTextField(
                  label: '',
                  hint: 'Password',
                  icon: Icons.lock_outline_rounded,
                  controller: _password,
                  obscureText: _obscure,
                  onToggleObscure: () => setState(() => _obscure = !_obscure),
                ),
                const SizedBox(height: 18),
                LabeledTextField(
                  label: '',
                  hint: 'Confirm Password',
                  icon: Icons.lock_outline_rounded,
                  controller: _confirmPassword,
                  obscureText: _obscureConfirm,
                  onToggleObscure: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Checkbox(
                      value: _remember,
                      onChanged: (v) =>
                          setState(() => _remember = v ?? false),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                    const Text(
                      'Remember me',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.title,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                PrimaryAuthButton(
                  label: 'Sign Up',
                  onPressed: _onSignUp,
                ),
                const SizedBox(height: 28),
                const OrContinueDivider(),
                const SizedBox(height: 20),
                NyumbaSocialRow(
                  onGoogle: () => _stubSocial('Google'),
                  onApple: () => _stubSocial('Apple'),
                ),
                const SizedBox(height: 32),
                LinkFooter(
                  lead: 'Already have an account?',
                  linkLabel: 'Log in',
                  onLink: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            const LoginScreen(enableHeaderHero: false),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
