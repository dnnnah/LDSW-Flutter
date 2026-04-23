import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'home_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=1200',
            fit: BoxFit.cover,
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: AppColors.gradientDark,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  _buildIcon(),
                  const SizedBox(height: AppSpacing.lg),
                  _buildTitle(),
                  const SizedBox(height: AppSpacing.xs),
                  _buildSubtitle(),
                  const Spacer(),
                  _buildLoginButton(context),
                  const SizedBox(height: AppSpacing.md),
                  _buildRegisterButton(context),
                  const SizedBox(height: AppSpacing.lg),
                  _buildFootnote(),
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: Colors.white.withOpacity(0.18), width: 1),
      ),
      child: const Icon(
        Icons.sports_esports_rounded,
        size: 56,
        color: Colors.white,
      ),
    );
  }

  Widget _buildTitle() {
    return const Text(
      'GameVault',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 52,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        letterSpacing: -2,
        height: 1,
      ),
    );
  }

  Widget _buildSubtitle() {
    return Text(
      'Tu catálogo de videojuegos',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 17,
        color: Colors.white.withOpacity(0.6),
        letterSpacing: -0.2,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const LoginScreen(),
          transitionsBuilder: (_, animation, __, child) => FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          ),
          transitionDuration: const Duration(milliseconds: 400),
        ),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md + 2),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: const Text(
          'Iniciar sesión',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.black,
            letterSpacing: -0.3,
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterButton(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const RegisterScreen(),
          transitionsBuilder: (_, animation, __, child) => FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: child,
          ),
          transitionDuration: const Duration(milliseconds: 400),
        ),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md + 2),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
        ),
        child: const Text(
          'Crear cuenta',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: -0.3,
          ),
        ),
      ),
    );
  }

  Widget _buildFootnote() {
    return Text(
      'Bienvenido a la pantalla de inicio · Hello World',
      style: TextStyle(
        fontSize: 13,
        color: Colors.white.withOpacity(0.3),
        letterSpacing: -0.1,
      ),
    );
  }
}
