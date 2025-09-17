import 'dart:async';
import 'dart:io';

import 'package:first_exam/screens/sign_in_screen.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:first_exam/controller/sign_up_sign_in_controller.dart';

class SignUp extends StatelessWidget {
  final controller = SignUpAndSignInController();

  SignUp({super.key});

  Widget _buildTextFieldValidate({
    required TextEditingController textController,
    required ValueNotifier<String?> errorNotifier,
    required String hintText,
    TextInputType? keyboardType,
    bool obscureText = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        children: [
          Container(
            height: 59,
            width: double.infinity,
            decoration: BoxDecoration(
              color: HexColor('#F3F3F3'),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: HexColor('#E0E0E0'),
                  blurRadius: 1,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Padding(
              padding: EdgeInsets.only(left: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    maxLength: 250,
                    textInputAction: TextInputAction.next,
                    controller: textController,
                    obscureText: obscureText,
                    keyboardType: keyboardType,
                    decoration: InputDecoration(
                      counterText: '',
                      border: InputBorder.none,
                      hintText: hintText,
                      hintStyle: TextStyle(
                        fontFamily: 'Outfit',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: HexColor('#666161'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 15,
            alignment: Alignment.centerLeft,
            child: ValueListenableBuilder<String?>(
              valueListenable: errorNotifier,
              builder: (context, error, child) {
                return error != null
                    ? Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Text(
                          error,
                          style: TextStyle(
                            fontFamily: 'Outfit',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Colors.red,
                          ),
                        ),
                      )
                    : Container();
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/bg/bg2.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20),
                Stack(
                  children: [
                    Row(
                      children: [
                        Transform.translate(
                          offset: Offset(0, -10),
                          child: FilledButton(
                            onPressed: () {
                              Navigator.of(context).pop(
                                MaterialPageRoute(
                                  builder: (context) => SignIn(),
                                ),
                              );
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.transparent,
                            ),
                            child: Image.asset('assets/icons/arrowgreen.png'),
                          ),
                        ),
                      ],
                    ),
                    Center(
                      child: Text(
                        'SIGN UP',
                        style: TextStyle(
                          fontFamily: 'Outfit',
                          fontSize: 20,
                          color: HexColor('#473B1E'),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                // SizedBox(height: 1),
                Text(
                  'Please enter the information\nbelow to access.',
                  style: TextStyle(
                    fontFamily: 'Outfit',
                    fontSize: 16,
                    color: HexColor('#473B1E'),
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 35),
                Image.asset('assets/icons/useroctagon.png'),
                SizedBox(height: 34),
                _buildTextFieldValidate(
                  textController: controller.firstnameController,
                  errorNotifier: controller.errorFirstnameNotifier,
                  hintText: 'First name',
                ),
                SizedBox(height: 5),
                _buildTextFieldValidate(
                  textController: controller.lastnameController,
                  errorNotifier: controller.errorLastnameNotifier,
                  hintText: 'Last name',
                ),
                SizedBox(height: 5),
                _buildTextFieldValidate(
                  textController: controller.emailController,
                  errorNotifier: controller.errorEmailNotifier,
                  hintText: 'Email',
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 5),
                _buildTextFieldValidate(
                  textController: controller.passwordController,
                  errorNotifier: controller.errorPasswordNotifier,
                  hintText: 'Password',
                  obscureText: true,
                ),
                SizedBox(height: 40),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        colors: [HexColor('#53CD9F'), HexColor('#0D7A5C')],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: FilledButton(
                      onPressed: () async {
                        if (!controller.validateAllFieldsForSignUp()) {
                          return;
                        }
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) => PopScope(
                            onPopInvoked: (didPop) => false,
                            child: Center(
                              child: RefreshIndicator(
                                onRefresh: () async {
                                  await Future.delayed(
                                    Duration(milliseconds: 500),
                                  );
                                },
                                child: SizedBox(
                                  height: 50,
                                  width: 50,
                                  child: CircularProgressIndicator(
                                    color: HexColor('#0D7A5C'),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                        try {
                          final error = await controller.signUp();
                          if (error == null) {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(builder: (context) => SignIn()),
                            );
                          } else {
                            Navigator.of(context).pop();
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(SnackBar(content: Text(error)));
                            Duration(seconds: 5);
                          }
                        } on SocketException catch (_) {
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Cannot connect to the server, Please check your internet.',
                              ),
                              duration: Duration(seconds: 5),
                            ),
                          );
                        } on TimeoutException catch (_) {
                          // Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Server not response, Please try again.',
                              ),
                              duration: Duration(seconds: 5),
                            ),
                          );
                        }
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        minimumSize: Size(double.infinity, 70),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        'SIGN UP',
                        style: TextStyle(
                          fontFamily: 'Outfit',
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
