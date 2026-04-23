import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo Móvil',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const WidgetsDemo(),
    );
  }
}

class WidgetsDemo extends StatelessWidget {
  const WidgetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Utilización de Widgets'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─────────────────────────────────────────
            // 1. WIDGET: Text
            // ─────────────────────────────────────────
            const Text(
              '1. Widget: Text',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Hola, soy un widget Text básico.',
              style: TextStyle(fontSize: 16),
            ),
            const Text(
              'Puedo tener color y tamaño personalizado.',
              style: TextStyle(fontSize: 16, color: Colors.indigo),
            ),
            const Text(
              'También puedo ser negrita o cursiva.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),

            const Divider(height: 32),

            // ─────────────────────────────────────────
            // 2. WIDGET: Row
            // ─────────────────────────────────────────
            const Text(
              '2. Widget: Row',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.blue[100],
                  child: const Text('Elemento 1'),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.green[100],
                  child: const Text('Elemento 2'),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.orange[100],
                  child: const Text('Elemento 3'),
                ),
              ],
            ),

            const Divider(height: 32),

            // ─────────────────────────────────────────
            // 3. WIDGET: Column
            // ─────────────────────────────────────────
            const Text(
              '3. Widget: Column',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  color: Colors.purple[100],
                  child: const Text('Fila 1 de la columna'),
                ),
                const SizedBox(height: 4),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  color: Colors.pink[100],
                  child: const Text('Fila 2 de la columna'),
                ),
                const SizedBox(height: 4),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  color: Colors.teal[100],
                  child: const Text('Fila 3 de la columna'),
                ),
              ],
            ),

            const Divider(height: 32),

            // ─────────────────────────────────────────
            // 4. WIDGET: Stack
            // ─────────────────────────────────────────
            const Text(
              '4. Widget: Stack',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Center(
              child: SizedBox(
                width: 200,
                height: 120,
                child: Stack(
                  children: [
                    Container(
                      width: 200,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.indigo[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    Positioned(
                      top: 20,
                      left: 20,
                      child: Container(
                        width: 100,
                        height: 60,
                        color: Colors.amber[300],
                      ),
                    ),
                    const Positioned(
                      bottom: 8,
                      right: 8,
                      child: Text(
                        'Encima de todo',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Divider(height: 32),

            // ─────────────────────────────────────────
            // 5. WIDGET: Container
            // ─────────────────────────────────────────
            const Text(
              '5. Widget: Container',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Center(
              child: Container(
                width: 250,
                height: 100,
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(2, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'Soy un Container\ncon decoración',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
