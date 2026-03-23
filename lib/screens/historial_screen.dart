import 'package:flutter/material.dart';

class HistorialScreen extends StatelessWidget {
  const HistorialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Historial de Tomas', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Image.network(
              'https://raw.githubusercontent.com/joelDB7/mis-imagenes/refs/heads/main/histoo.png',
              height: 150,
              errorBuilder: (context, error, stack) => const Icon(
                  Icons.calendar_month, size: 100, color: Colors.green),
            ),
          ],
        ),
      ),
    );
  }
}
