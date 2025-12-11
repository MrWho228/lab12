import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final emailController = TextEditingController();

  bool isValidEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  void validateAndSubmit() {
    final email = emailController.text.trim();

    if (email.isEmpty) {
      showError("Email cannot be empty.");
      return;
    }

    if (!isValidEmail(email)) {
      showError("Invalid email format.");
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
    final url = Uri.parse('https://flutterlab12.requestcatcher.com/reset');

    final payload = {
      "email": emailController.text.trim(),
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
        content: Text("Reset request sent!"),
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
            const Text("Reset Password", style: TextStyle(fontSize: 26)),
            const SizedBox(height: 25),

            TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
            const SizedBox(height: 25),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                elevation: 2,
              ),
              onPressed: validateAndSubmit,
              child: const Text("Reset"),
            ),
            const SizedBox(height: 15),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}
