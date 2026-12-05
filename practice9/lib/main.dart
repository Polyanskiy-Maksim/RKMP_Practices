import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'di/di.dart';
import 'pages/home_shell.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'routes.dart';
import 'theme/app_theme.dart';
import 'theme/theme_cubit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Регистрации Injectable должны быть доступны до построения экранов.
  setupDI();
  runApp(const TermsApp());
}

class TermsApp extends StatelessWidget {
  const TermsApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Один Cubit создаётся над MaterialApp и доступен на всех маршрутах.
    return BlocProvider(
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) {
          return MaterialApp(
            title: 'ИТ-термины',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            // Режим обновляется при emit без повторного запуска приложения.
            themeMode: mode,
            initialRoute: Routes.splash,
            routes: {
              Routes.splash: (_) => const LoadingPage(),
              Routes.login: (_) => const LoginPage(),
              Routes.register: (_) => const RegisterPage(),
            },
            onGenerateRoute: _buildRoute,
          );
        },
      ),
    );
  }

  Route<void>? _buildRoute(RouteSettings settings) {
    if (settings.name != Routes.home) return null;
    // Имя и почта приходят из формы и передаются в профиль.
    final user = settings.arguments as Map<String, String>? ?? const {};
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => HomeShell(
        fullName: user['name'] ?? 'Полянский Максим Дмитриевич',
        email: user['email'] ?? 'maksim@example.ru',
      ),
    );
  }
}
