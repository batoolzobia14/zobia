import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  String username = '';
  String email = '';
  String password = '';
  String phone = '';
  bool loading = false;

  // change if your backend is running elsewhere
  final String backendUrl = 'http://localhost:3000';

  Future<void> submit() async {
    if (!_form.currentState!.validate()) return;
    _form.currentState!.save();
    setState(() => loading = true);

    try {
      final url = Uri.parse('$backendUrl/api/login');
      final resp = await http.post(url,
          headers: {'Content-Type': 'application/json'},
          body: json.encode({'email': email, 'password': password}));

      final js = json.decode(resp.body);
      if (js['status'] == 'success') {
        // On success, go to dashboard
        Navigator.of(context).pushReplacementNamed('/dashboard');
      } else {
        _showMessage(js['message'] ?? 'Login failed');
      }
    } catch (e) {
      _showMessage('Network error: $e');
    } finally {
      setState(() => loading = false);
    }
  }

  void _showMessage(String m) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width > 700;
    return Scaffold(
      appBar: AppBar(title: Text('Login page')),
      body: Center(
        child: Container(
          width: wide ? 600 : double.infinity,
          padding: EdgeInsets.all(20),
          child: Card(
            elevation: 6,
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Form(
                key: _form,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      decoration: InputDecoration(labelText: 'Username'),
                      onSaved: (v) => username = v?.trim() ?? '',
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      decoration: InputDecoration(labelText: 'Email'),
                      onSaved: (v) => email = v?.trim() ?? '',
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      decoration: InputDecoration(labelText: 'Password'),
                      obscureText: true,
                      onSaved: (v) => password = v ?? '',
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Required' : null,
                    ),
                    SizedBox(height: 12),
                    TextFormField(
                      decoration: InputDecoration(labelText: 'Phone'),
                      onSaved: (v) => phone = v?.trim() ?? '',
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                    SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: loading ? null : submit,
                        child: loading
                            ? CircularProgressIndicator(color: Colors.white)
                            : Text('Submit'),
                      ),
                    ),
                    SizedBox(height: 8),
                    TextButton(
                      onPressed: () =>
                          Navigator.of(context).pushReplacementNamed('/register'),
                      child: Text('Create an account'),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
