import 'package:flutter/material.dart';

class MyLogo extends StatelessWidget {
  const MyLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Image(
      image: NetworkImage('https://picsum.photos/200/300'),
      width: 200,
      height: 200,
      fit: BoxFit.cover,
    );
  }
}
