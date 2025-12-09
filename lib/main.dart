import 'package:flutter/material.dart';
import 'signin_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Login System",
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Amiri',   // احذفها إذا ما عندك الخط
      ),

      // اتجاه الواجهة — إذا تبغاه إنجليزي احذف الـ Directionality
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.ltr,   // ← مهم؛ واجب الدكتور بالإنجليزي
          child: child!,
        );
      },

      home: const SignInPage(),
    );
  }
}
