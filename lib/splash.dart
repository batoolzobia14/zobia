import 'dart:async';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  // three random images (Unsplash)
  final List<String> images = [
    'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d?w=1200',
    'https://images.unsplash.com/photo-1499951360447-b19be8fe80f5?w=1200',
    'https://images.unsplash.com/photo-1503602642458-232111445657?w=1200',
  ];

  int index = 0;

  @override
  void initState() {
    super.initState();
    // rotate random pics and then go to login
    Timer.periodic(Duration(seconds: 1), (t) {
      setState(() {
        index = (index + 1) % images.length;
      });
    });

    // After 3 seconds navigate to Login
    Future.delayed(Duration(seconds: 4), () {
      Navigator.of(context).pushReplacementNamed('/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // background image
          Image.network(
            images[index],
            fit: BoxFit.cover,
            loadingBuilder: (ctx, child, progress) {
              if (progress == null) return child;
              return Center(child: CircularProgressIndicator());
            },
          ),
          Container(
            color: Colors.black.withOpacity(0.35),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Welcome',
                    style: TextStyle(
                        color: const Color.fromARGB(255, 255, 255, 255),
                        fontSize: 48,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Your demo web app',
                    style: TextStyle(color: Colors.white70, fontSize: 18)),
                SizedBox(height: 20),
                CircularProgressIndicator(color: Colors.brown),
              ],
            ),
          )
        ],
      ),
    );
  }
}
