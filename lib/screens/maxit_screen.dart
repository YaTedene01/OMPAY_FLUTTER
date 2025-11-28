import 'package:flutter/material.dart';

class MaxitScreen extends StatelessWidget {
  const MaxitScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: const Text(
          'Max it',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: const Center(
        child: Text(
          'Bienvenue sur Max it',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}