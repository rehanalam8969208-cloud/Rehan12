import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'audio_controller.dart';
import 'home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AudioController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rehan Music',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}
