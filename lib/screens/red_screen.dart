import 'package:flutter/material.dart';

class RedScreen extends StatelessWidget {
  final PageController pageController;
  const RedScreen({super.key, required this.pageController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.red,
        body: Center(
            child: ElevatedButton(
              onPressed: () {
                pageController.animateToPage(
                    0,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut);
              },
              child: const Text('Go home'),
            )
        )
    );
  }
}
