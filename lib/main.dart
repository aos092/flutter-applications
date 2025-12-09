import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: UserInputPage(),
  ));
}

class UserInputPage extends StatefulWidget {const UserInputPage({super.key});

@override
State<UserInputPage> createState() => _UserInputPageState();
}

class _UserInputPageState extends State<UserInputPage> {
  // 1. GLOBAL KEY: Required for Form validation
  final _formKey = GlobalKey<FormState>();

  // 2. CONTROLLERS: To get text and clear fields
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  // 3. VARIABLES for non-text inputs
  String? _selectedRole;
  bool _agreedToTerms = false;
  bool _isPasswordVisible = false;

  // Data for Dropdown
  final List<String> _roles = ['Admin', 'User', 'Guest'];

  @override
  void dispose() {
    // Always dispose controllers to free memory
    _nameController.dispose();
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  // Method to handle form submission
  void _submitForm() {
    // Validate returns true if all validators pass
    if (_formKey.currentState!.validate()) {

      // Check manual validation for Checkbox (since it's not a FormField)
      if (!_agreedToTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("You must agree to the terms!"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // If success, show data
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Form Submitted Successfully"),
          content: Text(
            "Name: ${_nameController.text}\n"
                "Email: ${_emailController.text}\n"
                "Role: $_selectedRole\n"
                "Agreed: $_agreedToTerms",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _resetForm(); // Optional: Clear form after success
              },
              child: const Text("OK"),
            )
          ],
        ),
      );
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset(); // Resets visual validation errors
    _nameController.clear();
    _emailController.clear();
    _passController.clear();
    setState(() {
      _selectedRole = null;
      _agreedToTerms = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Handling User Input")),
      // SingleChildScrollView avoids "Bottom Overflowed" error when keyboard opens
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey, // Connect the key to the Form
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Registration Form",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // --- 1. NAME INPUT (Standard Validation) ---
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Full Name",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                // Validator Logic
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  if (value.length < 3) {
                    return 'Name must be at least 3 characters';
                  }
                  return null; // Return null if valid
                },
              ),
              const SizedBox(height: 15),

              // --- 2. EMAIL INPUT (Regex Validation) ---
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "Email Address",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an email';
                  }
                  // Simple Regex for email
                  if (!value.contains('@') || !value.contains('.')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // --- 3. PASSWORD INPUT (Visibility Toggle) ---
              TextFormField(
                controller: _passController,
                obscureText: !_isPasswordVisible, // Hides text
                decoration: InputDecoration(
                  labelText: "Password",
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password is required';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 chars';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // --- 4. DROPDOWN INPUT ---
              DropdownButtonFormField<String>(
                value: _selectedRole,
                decoration: const InputDecoration(
                  labelText: "Select Role",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.work),
                ),
                items: _roles.map((String role) {
                  return DropdownMenuItem(value: role, child: Text(role));
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedRole = newValue;
                  });
                },
                validator: (value) =>
                value == null ? 'Please select a role' : null,
              ),
              const SizedBox(height: 15),

              // --- 5. CHECKBOX INPUT ---
              Row(
                children: [
                  Checkbox(
                    value: _agreedToTerms,
                    onChanged: (bool? value) {
                      setState(() {
                        _agreedToTerms = value ?? false;
                      });
                    },
                  ),
                  const Expanded(child: Text("I agree to Terms & Conditions")),
                ],
              ),
              const SizedBox(height: 20),

              // --- 6. SUBMIT BUTTON ---
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.blueAccent,
                ),
                child: const Text(
                  "Submit Data",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),

              TextButton(
                  onPressed: _resetForm,
                  child: const Text("Reset Form")
              )
            ],
          ),
        ),
      ),
    );
  }
}
