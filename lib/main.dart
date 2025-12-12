import 'package:flutter/material.dart';
import 'screens/home_page.dart';
import 'screens/library_page.dart';

void main() {
  runApp(const BacabacaApp());
}

class BacabacaApp extends StatelessWidget {
  const BacabacaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121826),
        cardColor: const Color(0xFF1B2436),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF8B5CF6),
        ),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  // ❗ JANGAN pakai const di sini
  final List<Widget> pages = [
    HomePage(),
    LibraryPage(),
    const Placeholder(), // Settings dummy untuk UTS
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        selectedItemColor: const Color(0xFF8B5CF6),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books),
            label: 'Library',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}