import 'package:flutter/material.dart';
import 'screens/signup_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/edit_profile_screen.dart';

class Routes {
  static const signup = '/signup';
  static const login = '/login';
  static const profile = '/profile';
  static const edit = '/edit';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      signup: (_) => const SignUpScreen(),
      login: (_) => const LoginScreen(),
      profile: (_) => const ProfileScreen(),
      edit: (_) => const EditProfileScreen(),
    };
  }
}
