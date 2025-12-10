import 'package:flutter/material.dart';
import 'package:zobia/splash.dart';
import 'package:zobia/login.dart';
import 'package:zobia/register.dart';
import 'package:zobia/dashboard.dart';
import 'package:zobia/users.dart';

void main() {
  runApp(MyWebApp());
}

class MyWebApp extends StatelessWidget {
  const MyWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Web App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Start at Splash
      home: SplashPage(),
      routes: {
        '/login': (_) => LoginPage(),
        '/register': (_) => RegisterPage(),
        '/dashboard': (_) => DashboardPage(),
        '/users': (_) => UsersPage(),
      },
   );
  }
}