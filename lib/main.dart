import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // 1. إخفاء شريط التصحيح الصغير
      title: ' Shared Preferences',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue), // 2. تغيير اللون للأزرق
        useMaterial3: true,
      ),
      home: const SharedPreferencesPage(),
    );
  }
}

class SharedPreferencesPage extends StatefulWidget {
  const SharedPreferencesPage({super.key});

  @override
  State<SharedPreferencesPage> createState() => _SharedPreferencesPageState();
}

class _SharedPreferencesPageState extends State<SharedPreferencesPage> {
  final TextEditingController _nameController = TextEditingController();
  String _savedName = '';

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedName = prefs.getString('name') ?? 'No name saved';
    });
  }

  Future<void> _saveName() async {
    // 3. إضافة شرط بسيط: لا تحفظ إذا كان الحقل فارغاً
    if (_nameController.text.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', _nameController.text);
    _nameController.clear();
    _loadName();

    // إخفاء لوحة المفاتيح بعد الحفظ
    FocusManager.instance.primaryFocus?.unfocus();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Name saved successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  Future<void> _clearName() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('name');
    _loadName();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Name cleared!'),
          backgroundColor: Colors.redAccent, // تغيير لون التنبيه للأحمر
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Shared Preferences'), // اختصار العنوان
        centerTitle: true, // 4. توسيط العنوان
      ),
      body: Padding(
        padding: const EdgeInsets.all(20), // زيادة المسافة قليلاً
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 5. تكبير البطاقة قليلاً وجعل النص في الوسط
            SizedBox(
              width: double.infinity,
              child: Card(
                elevation: 4, // إضافة ظل بسيط
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text(
                        'Saved Name:',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _savedName,
                        style: const TextStyle(fontSize: 24, color: Colors.blue), // تكبير الخط وتلوينه
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Enter your name',
                prefixIcon: Icon(Icons.person), // 6. إضافة أيقونة صغيرة
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // 7. تحسين شكل الأزرار
                ElevatedButton.icon(
                  onPressed: _saveName,
                  icon: const Icon(Icons.save),
                  label: const Text('Save'),
                ),
                ElevatedButton.icon(
                  onPressed: _clearName,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade100, // لون خلفية خفيف للزر
                    foregroundColor: Colors.red, // لون النص
                  ),
                  icon: const Icon(Icons.delete),
                  label: const Text('Clear'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
