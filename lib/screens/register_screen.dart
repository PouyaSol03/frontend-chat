import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  final VoidCallback onRegister;
  const RegisterScreen({required this.onRegister, super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  bool isLoading = false;
  String? error;

  Future<void> _register() async {
    setState(() { isLoading = true; error = null; });
    final ok = await AuthService().register(
      firstName: firstNameCtrl.text,
      lastName: lastNameCtrl.text,
      username: usernameCtrl.text,
      password: passwordCtrl.text,
    );
    setState(() { isLoading = false; });
    if (ok) {
      widget.onRegister();
      Navigator.pop(context); // Go back to login
    } else {
      setState(() => error = "Registration failed");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Register', style: TextStyle(fontSize: 28)),
              TextField(
                controller: firstNameCtrl,
                decoration: InputDecoration(labelText: 'First Name'),
              ),
              TextField(
                controller: lastNameCtrl,
                decoration: InputDecoration(labelText: 'Last Name'),
              ),
              TextField(
                controller: usernameCtrl,
                decoration: InputDecoration(labelText: 'Username'),
              ),
              TextField(
                controller: passwordCtrl,
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              if (error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(error!, style: TextStyle(color: Colors.red)),
                ),
              SizedBox(height: 20),
              isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                onPressed: _register,
                child: Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
