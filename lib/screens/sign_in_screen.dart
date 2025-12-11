import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'reset_password_screen.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';


class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}
class _SignInScreenState extends State<SignInScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isValidEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  void validateAndSubmit() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      showError("All fields are required.");
      return;
    }

    if (!isValidEmail(email)) {
      showError("Invalid email format.");
      return;
    }

    if (password.length < 7) {
      showError("Password must be at least 7 characters.");
      return;
    }

    showSuccess();
  }
  void showError(String text) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Error"),
        content: Text(text),
      ),
    );
  }
  void showSuccess() async {
    final url = Uri.parse('https://flutterlab12.requestcatcher.com/login');

    final payload = {
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
    };
    await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(payload),
    );

    showDialog(
      context: context,
      builder: (_) => const AlertDialog(
        title: Text("Success"),
        content: Text("Login data sent!"),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(26),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const FlutterLogo(size: 70),
            const SizedBox(height: 20),
            const Text("Flutter", style: TextStyle(fontSize: 28)),
            const SizedBox(height: 30),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                elevation: 2,
              ),
              onPressed: validateAndSubmit,
              child: const Text("Login"),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SignUpScreen()),
              ),
              child: const Text("Sign up"),
            ),
            const SizedBox(height: 10),

            TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ResetPasswordScreen()),
              ),
              child: const Text("Reset password"),
            ),
          ],
        ),
      ),
    );
  }
}
