import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'data/portfolio_data.dart';
import 'presentation/pages/home_page.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${PortfolioData.profile.name} | Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      // Follows the device / browser light-dark setting.
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}
