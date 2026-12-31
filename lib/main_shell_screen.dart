import 'package:flutter/material.dart';

class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('YenOff')),
      body: const Center(
        child: Text('YenOff — écran principal'),
      ),
    );
  }
}
