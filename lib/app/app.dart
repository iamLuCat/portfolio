import 'package:flutter/material.dart';
import 'package:portfolio/app/config/app_theme.dart' show AppTheme;
import 'main_layout.dart';
import 'package:portfolio/core/routing/app_router.dart';

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = createRouter();

    return MaterialApp.router(
      title: 'Pham Quang Vu Portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      routerConfig: router,
    );
  }
}
