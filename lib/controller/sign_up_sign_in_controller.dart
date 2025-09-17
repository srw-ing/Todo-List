// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:first_exam/config/api_config.dart';
import 'package:first_exam/model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:first_exam/controller/auth_controller.dart';

class SignUpAndSignInController {
  final firstnameController = TextEditingController();
  final lastnameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final errorFirstnameNotifier = ValueNotifier<String?>(null);
  final errorLastnameNotifier = ValueNotifier<String?>(null);
  final errorEmailNotifier = ValueNotifier<String?>(null);
  final errorPasswordNotifier = ValueNotifier<String?>(null);

  void validateFirstname() {
    final firstnameRegex = RegExp(r'^[a-zA-Z]+$');
    if (firstnameController.text.isEmpty) {
      errorFirstnameNotifier.value = 'Please enter firstname.';
    } else if (!firstnameRegex.hasMatch(firstnameController.text)) {
      errorFirstnameNotifier.value = 'Invalid firstname format.';
    } else {
      errorFirstnameNotifier.value = null;
    }
  }

  void validateLastname() {
    final lastnameRegex = RegExp(r'^[a-zA-Z]+$');
    if (lastnameController.text.isEmpty) {
      errorLastnameNotifier.value = 'Please enter lastname.';
    } else if (!lastnameRegex.hasMatch(lastnameController.text)) {
      errorLastnameNotifier.value = 'Invalid lastname format.';
    } else {
      errorLastnameNotifier.value = null;
    }
  }

  void validateEmail() {
    final emailRegex = RegExp(
      r'^[A-Za-z0-9]+(?:[.-][A-Za-z0-9]+)*@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}$',
    );
    if (emailController.text.isEmpty) {
      errorEmailNotifier.value = 'Please enter email.';
    } else if (!emailRegex.hasMatch(emailController.text)) {
      errorEmailNotifier.value = 'Invalid email format.';
    } else {
      errorEmailNotifier.value = null;
    }
  }

  void validatePassword() {
    final passwordRegex = RegExp(r'^[A-Za-z0-9].{3,}$');
    if (passwordController.text.isEmpty) {
      errorPasswordNotifier.value = 'Please enter password.';
    } else if (!passwordRegex.hasMatch(passwordController.text)) {
      if (passwordController.text.length < 4) {
        errorPasswordNotifier.value =
            'Password must have at least 4 characters.';
      } else {
        errorPasswordNotifier.value = 'Ivalid password format.';
      }
    } else {
      errorPasswordNotifier.value = null;
    }
  }

  bool validateAllFieldsForSignUp() {
    validateFirstname();
    validateLastname();
    validateEmail();
    validatePassword();
    return errorFirstnameNotifier.value == null &&
        errorLastnameNotifier.value == null &&
        errorEmailNotifier.value == null &&
        errorPasswordNotifier.value == null &&
        firstnameController.text.isNotEmpty &&
        lastnameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty;
  }

  bool validateAllFieldsForSignIn() {
    validateEmail();
    validatePassword();
    return errorEmailNotifier.value == null &&
        errorPasswordNotifier.value == null &&
        emailController.text.isNotEmpty &&
        passwordController.text.isNotEmpty;
  }

  UserModel get user => UserModel(
    email: emailController.text,
    password: passwordController.text,
    firstName: firstnameController.text,
    lastName: lastnameController.text,
  );

  Future<String?> signUp() async {
    try {
      final url = Uri.parse('$api_url/create_user');
      final body = jsonEncode(user.toJson());
      final response = await http
          .post(url, headers: api_headers, body: body)
          .timeout(Duration(seconds: 3));
      if (response.statusCode == 200) {
        print(response.body);
        return null;
      } else if (response.statusCode == 400) {
        final error = jsonDecode(response.body)['message'];
        return error;
      } else {
        print(response.reasonPhrase);
        return 'Unknown error: ${response.reasonPhrase}';
      }
    } on SocketException {
      rethrow;
    } on TimeoutException {
      rethrow;
    } catch (e) {
      print('Error sign up: $e');
      return 'Error sign up: $e';
    }
  }

  Future<Map<String, dynamic>?> signIn() async {
    try {
      final url = Uri.parse('$api_url/login');
      final body = jsonEncode({
        'user_email': emailController.text,
        'user_password': passwordController.text,
      });

      final response = await http
          .post(url, headers: api_headers, body: body)
          .timeout(Duration(seconds: 3));

      if (response.statusCode == 200) {
        final userData = jsonDecode(response.body);
        await AuthService.saveUserSession(userData);
        return userData;
      } else if (response.statusCode == 400) {
        final error =
            jsonDecode(response.body)['message'] ??
            'Email or password is incorrect.';
        return {'error': error};
      } else {
        print(response.reasonPhrase);
        return {'error': "Unknown error: ${response.reasonPhrase}"};
      }
    } on SocketException {
      rethrow;
    } on TimeoutException {
      rethrow;
    } catch (e) {
      print('Error sign in: $e');
      return {'error': "Error sign in: $e"};
    }
  }

  void dispose() {
    firstnameController.dispose();
    lastnameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    errorFirstnameNotifier.dispose();
    errorLastnameNotifier.dispose();
    errorEmailNotifier.dispose();
    errorPasswordNotifier.dispose();
  }
}
