import 'package:flutter/material.dart';

class AuthCoordinator {
  final BuildContext context;

  AuthCoordinator(this.context);

  void navigateToHome() {
    // Navigate to home screen based on user role
    Navigator.of(context).pushReplacementNamed('/menu');
  }

  void navigateToLogin() {
    Navigator.of(context).pushReplacementNamed('/login');
  }

  void navigateToRegister() {
    Navigator.of(context).pushNamed('/register');
  }
}
