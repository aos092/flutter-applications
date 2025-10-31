import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'المسبحة الإلكترونية',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: "المسبحة الإلكترونية"),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _subhanAllahCounter = 0;
  int _alhamdulillahCounter = 0;
  int _allahuAkbarCounter = 0;

  // --- دوال زيادة العدادات ---
  void _incrementSubhanAllah() {
    setState(() {
      if (_subhanAllahCounter >= 33) {
        _subhanAllahCounter = 0;
      } else {
        _subhanAllahCounter++;
      }
    });
  }

  void _incrementAlhamdulillah() {
    setState(() {
      if (_alhamdulillahCounter >= 33) {
        _alhamdulillahCounter = 0;
      } else {
        _alhamdulillahCounter++;
      }
    });
  }

  void _incrementAllahuAkbar() {
    setState(() {
      if (_allahuAkbarCounter >= 33) {
        _allahuAkbarCounter = 0;
      } else {
        _allahuAkbarCounter++;
      }
    });
  }

  // ---  دوال تصفير العدادات ---

  // دالة لتصفير عداد سبحان الله فقط
  void _resetSubhanAllah() {
    setState(() {
      _subhanAllahCounter = 0;
    });
  }

  // دالة لتصفير عداد الحمد لله فقط
  void _resetAlhamdulillah() {
    setState(() {
      _alhamdulillahCounter = 0;
    });
  }

  // دالة لتصفير عداد الله أكبر فقط
  void _resetAllahuAkbar() {
    setState(() {
      _allahuAkbarCounter = 0;
    });
  }

  // دالة لتصفير جميع العدادات (للزر العائم)
  void _resetAllCounters() {
    setState(() {

      _subhanAllahCounter = 0;
      _alhamdulillahCounter = 0;
      _allahuAkbarCounter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        title: const Text("المسبحة الإلكترونية"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(height: 20),
              _buildTasbihItem(
                title: "سبحان الله",
                counter: _subhanAllahCounter,
                onPressed: _incrementSubhanAllah,
                onReset: _resetSubhanAllah, // تمرير دالة التصفير الخاصة به
              ),
              const SizedBox(height: 25),
              _buildTasbihItem(
                title: "الحمد لله",
                counter: _alhamdulillahCounter,
                onPressed: _incrementAlhamdulillah,
                onReset: _resetAlhamdulillah, // تمرير دالة التصفير الخاصة به
              ),
              const SizedBox(height: 25),
              _buildTasbihItem(
                title: "الله أكبر",
                counter: _allahuAkbarCounter,
                onPressed: _incrementAllahuAkbar,
                onReset: _resetAllahuAkbar, // تمرير دالة التصفير الخاصة به
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),

    );
  }

  // --- vvv تعديل الدالة المساعدة هنا vvv ---
  Widget _buildTasbihItem({
    required String title,
    required int counter,
    required VoidCallback onPressed,
    required VoidCallback onReset, // إضافة دالة التصفير كمتطلب
  }) {
    return Column(
      children: [
        // صف لوضع العنوان وزر التصفير بجانب بعضهما
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // زر التصفير
            IconButton(
              icon: Icon(Icons.refresh, color: Colors.grey.shade600),
              onPressed: onReset, // استدعاء دالة التصفير عند الضغط
            ),
            // نستخدم Expanded لنجعل العنوان يأخذ المساحة المتبقية ويتوسط
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            // نضيف ويدجت وهمي بنفس حجم زر الأيقونة ليظل العنوان في المنتصف تماماً
            SizedBox(width: 48),
          ],
        ),
        const SizedBox(height: 8),
        // زر العداد الرئيسي
        ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            textStyle: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          child: Text('$counter'),
        ),
      ],
    );
  }
}
