import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/constants/app_strings.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_page.dart';
import 'features/project/project_page.dart';

/// Light by default; the header button flips it.
final themeMode = ValueNotifier<ThemeMode>(ThemeMode.light);

void toggleTheme() => themeMode.value =
    themeMode.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;

abstract final class Routes {
  static const home = '/';
  static String project(String slug) => '/projects/$slug';
}

final router = GoRouter(
  routes: [
    GoRoute(path: Routes.home, builder: (_, __) => const HomePage()),
    GoRoute(
      path: '/projects/:slug',
      builder: (_, s) => ProjectPage(slug: s.pathParameters['slug']!),
    ),
  ],
  errorBuilder: (_, __) => const HomePage(),
);

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<ThemeMode>(
        valueListenable: themeMode,
        builder: (_, mode, __) => MaterialApp.router(
          title: AppStrings.appTitle,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: mode,
          routerConfig: router,
        ),
      );
}
