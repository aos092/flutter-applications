import 'package:flutter/material.dart';
import 'services/user_service.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final user = TextEditingController();
  final pass = TextEditingController();
  final dept = TextEditingController();

  final UserService service = UserService();

  void register() async {
    await service.save(user.text, pass.text, dept.text);

    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User Registered Successfully")));

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: user,
              decoration: const InputDecoration(labelText: "Username"),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: pass,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: dept,
              decoration: const InputDecoration(labelText: "Department"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: register,
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
