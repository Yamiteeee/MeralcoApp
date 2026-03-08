import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const MeralcoClone());
}

class MeralcoClone extends StatelessWidget {
  const MeralcoClone({super.key});

  @override
  Widget build(BuildContext context) {

    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );

  }
}