import 'package:flutter/material.dart';

/// Tela de abertura: logo e nome do app. Fica visível enquanto o Firebase
/// verifica a sessão salva (o router garante um tempo mínimo na tela).
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  // Mesmo verde do ícone do app (ver `flutter_launcher_icons` no pubspec).
  static const _background = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.headlineMedium
        ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold);
    return Scaffold(
      backgroundColor: _background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, size: 112, color: Colors.white),
            const SizedBox(height: 24),
            Text('Gestão de Alimentos', style: titleStyle),
            const SizedBox(height: 8),
            const Text(
              'Controle a validade e evite desperdício',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 40),
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
