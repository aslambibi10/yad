import 'package:flutter/material.dart';

// ek screen se data dosre screen le k jana
// kuch information hoti ha that we want to display on another screen

class WelcomeScreen extends StatelessWidget {
  final String name;
  const WelcomeScreen({super.key, required this.name });// this a constructor
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('passing data in Navigation $name'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: TextField(

      ),
    );
  }
}
