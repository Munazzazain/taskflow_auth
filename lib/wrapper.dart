import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskflow_auth/core/services/auth_service.dart';
import 'package:taskflow_auth/features/auth/presentation/providers/auth_provider.dart';
import 'package:taskflow_auth/features/auth/presentation/screens/login_screen.dart';
import 'package:taskflow_auth/features/auth/presentation/screens/signup_screen.dart';
import 'package:taskflow_auth/features/home/presentation/screens/home_screen.dart';
import 'package:taskflow_auth/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:taskflow_auth/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:taskflow_auth/shared/widgets/loading_widget.dart';

class AppWrapper extends StatelessWidget {
  const AppWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final onboardingProvider = context.watch<OnboardingProvider>();

    // If onboarding is not complete, show the onboarding screen
    if (!onboardingProvider.isOnboardingComplete) {
      return const OnboardingScreen();
    }

    // Once onboarding is complete, listen to auth state
    switch (authProvider.status) {
      case AuthStatus.uninitialized:
        return const LoadingWidget(message: 'Initializing...');
      case AuthStatus.unauthenticated:
        return const _AuthNavigator();
      case AuthStatus.authenticated:
        return const HomeScreen();
    }
  }
}

class _AuthNavigator extends StatefulWidget {
  const _AuthNavigator({Key? key}) : super(key: key);

  @override
  State<_AuthNavigator> createState() => _AuthNavigatorState();
}

class _AuthNavigatorState extends State<_AuthNavigator> {
  bool _isLoginPage = true;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (!_isLoginPage) {
          setState(() {
            _isLoginPage = true;
          });
          return false;
        }
        return true;
      },
      child: _isLoginPage
          ? LoginScreen(onSignUpTapped: () {
              setState(() {
                _isLoginPage = false;
              });
            })
          : SignUpScreen(onSignInTapped: () {
              setState(() {
                _isLoginPage = true;
              });
            }),
    );
  }
}