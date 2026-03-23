import 'package:flutter/material.dart';

class AlarmasScreen extends StatelessWidget {
  const AlarmasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alarmas'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Mis Alarmas', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Image.network(
              'https://raw.githubusercontent.com/joelDB7/mis-imagenes/refs/heads/main/relojdeare.jfif',
              height: 150,
              errorBuilder: (context, error, stack) =>
                  const Icon(Icons.alarm, size: 100, color: Colors.orange),
            ),
          ],
        ),
      ),
    );
  }
}
