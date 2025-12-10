import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class RegisterPage extends StatefulWidget {
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _form = GlobalKey<FormState>();
  String name = '';
  String email = '';
  String password = '';
  String phone = '';
  bool loading = false;
  final String backendUrl = 'http://localhost:3000';

  Future<void> submit() async {
    _form.currentState!.save();
    setState(() => loading = true);

    try {
      final url = Uri.parse('$backendUrl/api/register');
      final resp = await http.post(url,
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            'name': name,
            'email': email,
            'password': password,
            'phone': phone
          }));

      final js = json.decode(resp.body);
      if (js['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Registered successfully')));
        Navigator.of(context).pushReplacementNamed('/login');
      } else {
        _showMsg(js['message'] ?? 'Register failed');
      }
    } catch (e) {
      _showMsg('Network error: $e');
    } finally {
      setState(() => loading = false);
    }
  }

  void _showMsg(String m) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width > 700;
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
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
                      decoration: InputDecoration(labelText: 'Name'),
                      onSaved: (v) => name = v?.trim() ?? '',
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
                            : Text('Register'),
                      ),
                    ),
                    SizedBox(height: 8),
                    TextButton(
                        onPressed: () =>
                            Navigator.of(context).pushReplacementNamed('/login'),
                        child: Text('Already have an account? Login'))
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
