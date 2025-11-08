import 'package:flutter/material.dart';
import 'package:flutter_api_practice/services/api_services.dart';

import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool isLoading = false;
  bool isPassword = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              decoration: InputDecoration(hintText: "Email"),
              controller: emailController,
            ),
            TextField(
              decoration: InputDecoration(
                hintText: "Password",
                suffix: IconButton(
                  onPressed: () {
                    setState(() {
                      isPassword = !isPassword;
                    });
                  },
                  icon: Icon(Icons.visibility),
                ),
              ),
              obscureText: !isPassword,
              controller: passwordController,
            ),
            ElevatedButton(
              onPressed: () async {
                setState(() {
                  isLoading = true;
                });
                bool isLoggedIn = await ApiServices.login(
                  context: context,
                  email: emailController.text,
                  password: passwordController.text,
                );
                setState(() {
                  isLoading = false;
                });

                if (isLoggedIn) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                    (predicate) => false,
                  );
                }
              },
              child: Text(isLoading ? "Logging in ..." : "Login"),
            ),
          ],
        ),
      ),
    );
  }
}
