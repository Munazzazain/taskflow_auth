import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:taskflow_auth/core/config/theme/app_theme.dart';
import 'package:taskflow_auth/core/services/auth_service.dart';
import 'package:taskflow_auth/features/auth/presentation/providers/auth_provider.dart';
import 'package:taskflow_auth/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:taskflow_auth/features/settings/presentation/providers/theme_provider.dart';
import 'package:taskflow_auth/wrapper.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // Here you would set up dependency injection, e.g., GetIt or Riverpod
  runApp(const TaskFlowAuthApp());
}

class TaskFlowAuthApp extends StatelessWidget {
  const TaskFlowAuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Foundational services that don't change
        Provider<AuthService>(create: (_) => AuthService()),

        // Providers that depend on services and notify listeners
        ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(context.read<AuthService>()),
        ),
        ChangeNotifierProvider<ThemeProvider>(
          create: (_) => ThemeProvider(),
        ),
        ChangeNotifierProvider<OnboardingProvider>(
          create: (_) => OnboardingProvider(),
        ),
      ],
      child: Consumer<ThemeProvider>(builder: (context, themeProvider, child) {
        return MaterialApp(
            title: 'TaskFlow Auth',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme, // We will build this out later
            themeMode: themeProvider.themeMode,
            debugShowCheckedModeBanner: false,
            home: const AppWrapper());
      }),
    );
  }
}
