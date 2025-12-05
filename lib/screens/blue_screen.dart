import 'package:flutter/material.dart';
import 'package:uebung1/screens/red_screen.dart';

class BlueScreen extends StatelessWidget {
  final PageController pageController;
  const BlueScreen({super.key, required this.pageController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.blue,
        body: Center(
            child: ElevatedButton(
              onPressed: () {
                pageController.animateToPage(
                    2,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut);
              },
              child: const Text('Go to red'),
            )
        )
    );
  }
}
