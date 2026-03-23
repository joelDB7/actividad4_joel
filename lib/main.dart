import 'package:flutter/material.dart';
import 'package:myapp/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MiPastilleroApp());
}

class MiPastilleroApp extends StatelessWidget {
  const MiPastilleroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      title: 'Pastillero Joel Delgado',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1565C0),
        scaffoldBackgroundColor: const Color(0xFFBBDEFB), // Azul claro de fondo
      ),
    );
  }
}
