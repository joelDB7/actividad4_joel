import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.child});

  final Widget child;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          switch (index) {
            case 0:
              context.go('/pastillas');
              break;
            case 1:
              context.go('/alarmas');
              break;
            case 2:
              context.go('/historial');
              break;
            case 3:
              context.go('/tonos');
              break;
            case 4:
              context.go('/perfil');
              break;
          }
        },
        selectedItemColor: const Color(0xFF1565C0),
        unselectedItemColor: Colors.grey[600],
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.medical_information), label: 'Pastillas'),
          BottomNavigationBarItem(
              icon: Icon(Icons.hourglass_empty), label: 'Alarmas'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Historial'),
          BottomNavigationBarItem(icon: Icon(Icons.volume_up), label: 'Tonos'),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_circle), label: 'Perfil'),
        ],
      ),
    );
  }
}
