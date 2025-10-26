import 'package:flutter/material.dart';

class LoginDemoView extends StatefulWidget {
  const LoginDemoView({super.key});

  @override
  State<LoginDemoView> createState() => _LoginDemoViewState();
}

class _LoginDemoViewState extends State<LoginDemoView> {
  final _formKey = GlobalKey<FormState>();
  String _email = 'cela';
  String _password = '123';
  bool _loading = false;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _loading = false);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Demo login: $_email')));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Email'),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Masukkan email' : null,
                    onSaved: (v) => _email = v ?? '',
                  ),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Password'),
                    obscureText: true,
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Masukkan password' : null,
                    onSaved: (v) => _password = v ?? '',
                  ),
                  const SizedBox(height: 12),
                  _loading
                      ? const CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: _submit,
                          child: const Text('Login (demo)'),
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
