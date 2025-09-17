import 'dart:developer';
import 'package:first_exam/model/user_model.dart';
import 'package:first_exam/screens/list_and_search_screen.dart';
import 'package:first_exam/controller/auth_controller.dart';
import 'package:first_exam/screens/sign_in_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    await Future.delayed(Duration(seconds: 2));
    try {
      final isLogin = await AuthService.isLogIn();
      if (isLogin) {
        final userData = await AuthService.getUserData();
        if (userData != null) {
          final user = UserModel.fromJson(userData);
          if (mounted) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => ListAndSearch(user: user),
              ),
            );
            return;
          }
        }
      }
    } catch (e) {
      log('Auth error: $e');
    }
    if (mounted) {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => SignIn()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/bg/bg.png'),
              fit: BoxFit.fill,
            ),
          ),
        ),
      ),
    );
  }
}
