import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/auth_ui_state.dart';
import '../../../../shared/widgets/header_logo.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../../../shared/widgets/footer_buttons.dart';
import '../../domain/entities/user.dart';
import '../../../projects/presentation/pages/home_page.dart';
import 'register_page.dart';
import '../../../../core/di/dependencies.dart';

/// Página de inicio de sesión
class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Consumer<AuthProvider>(
              builder: (context, authProvider, _) {
                // Escuchar cambios de estado para navegar
                _handleAuthState(authProvider.state);

                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const HeaderLogo(),
                    const SizedBox(height: 32),
                    CustomTextField(
                      controller: _emailCtrl,
                      label: 'Email',
                      hint: 'tu@email.com',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _passwordCtrl,
                      label: 'Contraseña',
                      isPassword: true,
                      prefixIcon: Icons.lock_outline,
                    ),
                    if (authProvider.state.status == AuthStatus.error) ...[
                      const SizedBox(height: 12),
                      Text(
                        authProvider.state.errorMessage ?? 'Error desconocido',
                        style: TextStyle(color: colorScheme.error),
                        textAlign: TextAlign.center,
                      ),
                    ],
                    const SizedBox(height: 24),
                    FooterButtons(
                      primaryText: 'Iniciar Sesión',
                      secondaryText: 'Crear Cuenta',
                      isLoading: authProvider.state.status == AuthStatus.loading,
                      onPrimaryPressed: _signIn,
                      onSecondaryPressed: () {
                        authProvider.resetState();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const RegisterPage()),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _signIn() {
    if (_emailCtrl.text.trim().isEmpty || _passwordCtrl.text.trim().isEmpty) return;
    context.read<AuthProvider>().signIn(
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text.trim(),
    );
  }

  void _handleAuthState(AuthUIState state) {
    if (state.status == AuthStatus.success && state.user != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      });
    }
  }
}
