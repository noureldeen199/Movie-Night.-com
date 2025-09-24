import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/player.dart';

void main() {
  runApp(MovieNightApp());
}

class MovieNightApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Night',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color(0xFF0B0F17),
        primaryColor: Color(0xFF0EA5FF),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomeScreen(),
      routes: {
        PlayerScreen.routeName: (context) => PlayerScreen(),
      },
    );
  }
}
