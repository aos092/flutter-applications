import 'package:flutter/material.dart';
import 'home_page.dart';
import 'signup_page.dart';
import 'reset_password_page.dart';
import 'services/user_service.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final user = TextEditingController();
  final pass = TextEditingController();

  final UserService service = UserService();

  void login() async {
    bool ok = await service.checkValue(user.text, pass.text);

    if (ok) {
      Navigator.push(context,
          MaterialPageRoute(builder: (c) => HomePage(username: user.text)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Incorrect username or password")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign In")),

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

            ElevatedButton(
              onPressed: login,
              child: const Text("Sign In"),
            ),

            TextButton(
              onPressed: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (c)=> const SignUpPage()));
              },
              child: const Text("Create New Account"),
            ),

            TextButton(
              onPressed: (){
                Navigator.push(context,
                    MaterialPageRoute(builder: (c)=> const ResetPasswordPage()));
              },
              child: const Text("Reset Password"),
            ),
          ],
        ),
      ),
    );
  }
}
