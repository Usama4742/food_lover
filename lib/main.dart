import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_lover/screens/mobile/mobile_layout.dart';
// import 'package:food_lover/screens/web/web_layout.dart';
import 'package:food_lover/theme.dart.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Lover!!',
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,
      theme: darkTheme,
      darkTheme: darkTheme,
      home: MobileLayout(),
    );
  }
}
