import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'blue_screen.dart';

class GreenScreen extends StatefulWidget {
  final PageController pageController;

  const GreenScreen({super.key, required this.pageController});

  @override
  State<GreenScreen> createState() => _GreenScreenState();
}

class _GreenScreenState extends State<GreenScreen> {

  String _text = 'Warten auf Daten....';
  bool _loading = true;

  Future<void> _getData() async {
    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _text = data['title'];
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _loading = false;
        _text = 'Fehler beim Laden der Daten';
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _getData();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                widget.pageController.animateToPage(
                    1,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut);
              },
              child: const Text('Go to blue'),
            ),
            _loading ? const CircularProgressIndicator() : Text(_text),

          ],
        )
      )
    );
  }
}
