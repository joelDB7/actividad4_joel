
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/screens/alarmas_screen.dart';
import 'package:myapp/screens/historial_screen.dart';
import 'package:myapp/screens/home_screen.dart';
import 'package:myapp/screens/pastillas_screen.dart';
import 'package:myapp/screens/perfil_screen.dart';
import 'package:myapp/screens/tonos_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  initialLocation: '/pastillas',
  navigatorKey: _rootNavigatorKey,
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return HomeScreen(child: child);
      },
      routes: [
        GoRoute(
          path: '/pastillas',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PastillasScreen(),
          ),
        ),
        GoRoute(
          path: '/alarmas',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: AlarmasScreen(),
          ),
        ),
        GoRoute(
          path: '/historial',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: HistorialScreen(),
          ),
        ),
        GoRoute(
          path: '/tonos',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: TonosScreen(),
          ),
        ),
        GoRoute(
          path: '/perfil',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PerfilScreen(),
          ),
        ),
      ],
    ),
  ],
);

