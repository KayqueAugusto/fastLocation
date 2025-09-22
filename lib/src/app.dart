import 'package:flutter/material.dart';
import 'routes.dart';
import 'modules/splash_page.dart';
import 'modules/home_page.dart';
import 'modules/history_page.dart';


class FastLocationApp extends StatelessWidget {
  const FastLocationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FastLocation',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.splash,
      routes: {
        Routes.splash: (_) => const SplashPage(),
        Routes.home: (_) => const HomePage(),
        '/history': (_) => const HistoryPage(), 
      },
    );
  }
}
