import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de Videojuegos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ─────────────────────────────────────────
          // Image: imagen de fondo desde URL
          // ─────────────────────────────────────────
          Image.network(
            'https://images.unsplash.com/photo-1542751371-adc38448a05e?w=1200',
            fit: BoxFit.cover,
          ),

          // ─────────────────────────────────────────
          // Capa oscura encima de la imagen
          // ─────────────────────────────────────────
          Container(color: Colors.black.withOpacity(0.65)),

          // ─────────────────────────────────────────
          // Contenido principal
          // ─────────────────────────────────────────
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ícono de la app
              const Icon(
                Icons.sports_esports_rounded,
                size: 90,
                color: Colors.purpleAccent,
              ),

              const SizedBox(height: 24),

              // Nombre de la aplicación
              const Text(
                'GameVault',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 3,
                ),
              ),

              const SizedBox(height: 8),

              // Subtítulo
              const Text(
                'Catálogo de Videojuegos',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.purpleAccent,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 24),

              // Mensaje de bienvenida
              const Text(
                'Hello World',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white70,
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Bienvenido a la pantalla de inicio',
                style: TextStyle(fontSize: 16, color: Colors.white60),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
