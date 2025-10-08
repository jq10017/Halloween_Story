import 'package:flutter/material.dart';
import 'routes/home_page.dart';
import 'routes/story_page.dart';
import 'routes/ending_page.dart';

void main() => runApp(const SpookyApp());

class SpookyApp extends StatelessWidget {
  const SpookyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spooky Story 👻',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      routes: {
        '/': (_) => const HomePage(),
        '/story': (_) => const StoryPage(),
        '/end': (_) => const EndingPage(),
      },
    );
  }
}