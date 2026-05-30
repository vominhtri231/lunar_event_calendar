import 'package:flutter/material.dart';

import 'features/app-shell.dart';

/// Root widget: themes + the navigation shell. Tết-red seed color.
class LunarCalendarApp extends StatelessWidget {
  const LunarCalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFFC62828); // đỏ Tết
    return MaterialApp(
      title: 'Lịch Âm',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const AppShell(),
    );
  }
}
