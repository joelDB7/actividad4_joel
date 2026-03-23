import 'package:flutter/material.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perfil'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Mi Perfil', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Image.network(
              'https://raw.githubusercontent.com/joelDB7/mis-imagenes/refs/heads/main/usu.png',
              height: 150,
              errorBuilder: (context, error, stack) =>
                  const Icon(Icons.person, size: 100, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
