import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:uebung1/screens/avatar.dart';
import 'package:uebung1/screens/blue_screen.dart';
import 'package:uebung1/screens/green_screen.dart';
import 'package:uebung1/screens/logo.dart';
import 'package:uebung1/screens/red_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePageNav(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      backgroundColor: Theme
          .of(context)
          .primaryColor,
      body: Center(
        child: Container(
          color: Colors.blue,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //GreenScreen(),
              Container(color: Colors.yellow, width: 100, height: 100),
              Icon(Icons.accessibility, size: 50),
              Row(children: [MyAvatar(), MyLogo()]),
            ],
          ),
        ),
      ),
    );
  }
}

class MyHomePageNav extends StatefulWidget {
  const MyHomePageNav({super.key});

  @override
  State<MyHomePageNav> createState() => _MyHomePageNavState();
}

class _MyHomePageNavState extends State<MyHomePageNav> {
  int currentIndex = 0;
  PageController pageController = PageController(initialPage: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Navigation")),
      backgroundColor: Theme
          .of(context)
          .primaryColor,
      body: PageView(
          controller: pageController,
          onPageChanged: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          children: [
            GreenScreen(pageController: pageController),
            BlueScreen(pageController: pageController),
            RedScreen(pageController: pageController)
          ],
    ),
    bottomNavigationBar: BottomNavigationBar(
    items: [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Green"),
    BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Blue"),
    BottomNavigationBarItem(
    icon: Icon(Icons.accessibility),
    label: "Red",
    ),
    ],
    currentIndex: currentIndex,
    onTap: (index) {
    pageController.animateToPage(
    index,
    duration: Duration(milliseconds: 400),
    curve: Curves.easeIn,
    );
    },
    )
    ,
    );
  }
}
