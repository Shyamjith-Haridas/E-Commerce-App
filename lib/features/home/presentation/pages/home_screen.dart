import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('widget rebuild?');
    return Scaffold(body: Center(child: Text("Home screen")));
  }
}
