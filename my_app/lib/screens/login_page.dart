import 'package:flutter/material.dart';
import './dashbaord/dashboard.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = TextEditingController();
    final passController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(controller: userController, decoration: const InputDecoration(labelText: "Username")),
            const SizedBox(height: 16),
            TextField(controller: passController, obscureText: true, decoration: const InputDecoration(labelText: "Password")),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) =>  Dashboard()));
              },
              child: const Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
