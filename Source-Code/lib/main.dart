import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'home_screen.dart';
import 'provider/statements_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => StatementsProvider(),
      child: const CALIVAApp(),
    ),
  );
}

/// CALIVA - Cultural Calendar Application
/// A warm heritage-inspired Material 3 app for cultural calendar management
class CALIVAApp extends StatefulWidget {
  const CALIVAApp({super.key});

  @override
  State<CALIVAApp> createState() => _CALIVAAppState();
}

class _CALIVAAppState extends State<CALIVAApp> {
  bool _isDarkMode = false;

  void _toggleDarkMode() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CALIVA - Cultural Calendar',
      debugShowCheckedModeBanner: false, // Disable debug banner
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6B4210), // Deep terracotta
          secondary: const Color(0xFFD4A853), // Gold
          brightness: Brightness.light,
        ),
        // Warm heritage color palette
        scaffoldBackgroundColor: const Color(0xFFF5EDE3),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6B4210),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6B4210),
          secondary: const Color(0xFFD4A853),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3E260A),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: CALIVAHome(
        isDarkMode: _isDarkMode,
        onToggleDarkMode: _toggleDarkMode,
      ),
    );
  }
}

/// Simple placeholder home screen for CALIVA
class CALIVAHomeScreen extends StatelessWidget {
  const CALIVAHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CALIVA'),
        backgroundColor: const Color(0xFF6B4210),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.calendar_today,
              size: 128,
              color: const Color(0xFFD4A853),
            ),
            const SizedBox(height: 24),
            const Text(
              'CALIVA - Cultural Calendar',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D1B00),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Heritage Calendar',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF6B4210),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF6B4210),
        selectedItemColor: const Color(0xFFD4A853),
        unselectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.brush),
            label: 'Art',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.celebration),
            label: 'Events',
          ),
        ],
      ),
    );
  }
}