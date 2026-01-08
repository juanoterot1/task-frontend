import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'presentation/pages/task_list_page.dart';

void main() {
  runApp(const ProviderScope(child: TodoApp()));
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTextTheme = GoogleFonts.spaceGroteskTextTheme();
    final displayTextTheme = GoogleFonts.dmSerifDisplayTextTheme();
    final theme = ThemeData(
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: Color(0xFF0F766E),
        onPrimary: Colors.white,
        secondary: Color(0xFFF59E0B),
        onSecondary: Colors.white,
        error: Color(0xFFB42318),
        onError: Colors.white,
        background: Color(0xFFF8F4EE),
        onBackground: Color(0xFF1F2937),
        surface: Colors.white,
        onSurface: Color(0xFF1F2937),
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: displayTextTheme.displayLarge,
        displayMedium: displayTextTheme.displayMedium,
        displaySmall: displayTextTheme.displaySmall,
        headlineLarge: displayTextTheme.headlineLarge,
        headlineMedium: displayTextTheme.headlineMedium,
        headlineSmall: displayTextTheme.headlineSmall,
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: Colors.transparent,
        foregroundColor: Color(0xFF1F2937),
      ),
      scaffoldBackgroundColor: const Color(0xFFF8F4EE),
      useMaterial3: true,
    );

    return MaterialApp(
      title: 'To-Do',
      theme: theme,
      home: const TaskListPage(),
    );
  }
}
