import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'landing_page.dart'; //import 'portfolio_page.dart';

// ─── Router ───────────────────────────────────────────────────────────────────
final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LandingPage(),
    ),
  ],
);

// ─── Entry Point ─────────────────────────────────────────────────────────────
void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Dev Portfolio',
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      theme: ThemeData(
        scaffoldBackgroundColor: AC.bg,
        colorScheme: const ColorScheme.dark(
          primary: AC.orange,
          surface: AC.bgCard,
        ),
      ),
    );
  }
}
