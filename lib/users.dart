import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UsersPage extends StatefulWidget {
  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  final String backendUrl = 'http://localhost:3000';
  List users = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    setState(() => loading = true);
    try {
      final url = Uri.parse('$backendUrl/api/users');
      final resp = await http.get(url);
      final js = json.decode(resp.body);
      if (js['status'] == 'success') {
        setState(() => users = js['users'] ?? []);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to load users')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Network error: $e')));
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Users'),
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : users.isEmpty
              ? Center(child: Text('No users found'))
              : ListView.builder(
                  padding: EdgeInsets.all(12),
                  itemCount: users.length,
                  itemBuilder: (ctx, i) {
                    final u = users[i];
                    return Card(
                      color: Colors.indigo.shade50,
                      margin: EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        leading: CircleAvatar(child: Text((u['name'] ?? 'U').toString().substring(0,1))),
                        title: Text(u['name'] ?? ''),
                        subtitle: Text(u['email'] ?? ''),
                        trailing: Text(u['phone'] ?? ''),
                      ),
                    );
                  },
                ),
    );
  }
}