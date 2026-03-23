
import 'package:flutter/material.dart';

class PastillasScreen extends StatelessWidget {
  const PastillasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pastillas'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Inventario de Pastillas',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Image.network(
              'https://raw.githubusercontent.com/joelDB7/mis-imagenes/refs/heads/main/ketorolaco.jfif',
              height: 150,
              errorBuilder: (context, error, stack) =>
                  const Icon(Icons.medication, size: 100, color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}
