import 'package:flutter/material.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/activate_account_screen.dart';
import '../screens/home/home_screen.dart';

class AppRoutes {
  // Noms des routes
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String activate = '/activate';
  static const String home = '/home';

  // Map des routes
  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),
    home: (context) => const HomeScreen(),
  };

  // Gestion des routes avec paramètres
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == activate) {
      final phoneNumber = settings.arguments as String? ?? '';
      return MaterialPageRoute(
        builder: (_) => ActivateAccountScreen(phoneNumber: phoneNumber),
      );
    }
    return null;
  }
}
