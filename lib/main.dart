import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/aboutPage.dart';
import 'pages/mapsPage.dart';
import 'pages/serviceFormPage.dart';
import 'pages/serviceListPage.dart';
import 'pages/settingsPage.dart';
import 'pages/registerPage.dart';
import 'services/theme_provider.dart';
import 'routes.dart';
import 'pages/loginPage.dart';
import 'pages/homePage.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Crud Services',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: themeProvider.themeColor),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.login,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.login:
            return MaterialPageRoute(
              settings: const RouteSettings(name: AppRoutes.login),
              builder: (_) => const LoginPage(),
            );
          case AppRoutes.register:
            return MaterialPageRoute(
              settings: const RouteSettings(name: AppRoutes.register),
              builder: (_) => const RegisterPage(),
            );
          case AppRoutes.home:
            return MaterialPageRoute(
              settings: const RouteSettings(name: AppRoutes.home),
              builder: (_) => const HomePage(),
            );
          case AppRoutes.services:
            return MaterialPageRoute(
              settings: const RouteSettings(name: AppRoutes.services),
              builder: (_) => const ServiceListPage(),
            );
          case AppRoutes.serviceNew:
            return MaterialPageRoute(
              settings: const RouteSettings(name: AppRoutes.serviceNew),
              builder: (_) => const ServiceFormPage(),
            );
          case AppRoutes.about:
            return MaterialPageRoute(
              settings: const RouteSettings(name: AppRoutes.about),
              builder: (_) => const AboutPage(),
            );
          case AppRoutes.settings:
            return MaterialPageRoute(
              settings: const RouteSettings(name: AppRoutes.settings),
              builder: (_) => const SettingsPage(),
            );
          case AppRoutes.maps:
            final args = settings.arguments as String;
            return MaterialPageRoute(
              builder: (_) => MapsPage(address: args),
            );
          default:
            return MaterialPageRoute(builder: (_) => const LoginPage());
        }
      },
    );
  }
}