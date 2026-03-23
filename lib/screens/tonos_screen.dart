import 'package:flutter/material.dart';

class TonosScreen extends StatelessWidget {
  const TonosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tonos'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Tono de Alarma', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Image.network(
              'https://raw.githubusercontent.com/joelDB7/mis-imagenes/refs/heads/main/tilin.jfif',
              height: 150,
              errorBuilder: (context, error, stack) =>
                  const Icon(Icons.music_note, size: 100, color: Colors.purple),
            ),
          ],
        ),
      ),
    );
  }
}
