import 'package:book_progress/features/books/books_page.dart';
import 'package:book_progress/features/settings/settings_page.dart';
import 'package:book_progress/features/statistics/statistics_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final List<Widget> _pages = const [
    BooksPage(),
    StatisticsPage(),
    SettingsPage()
  ];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body:_pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          setState(() {
            _currentIndex = index;
          });
        },
        
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Books',
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Statistics',
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
            ),
        ]
        ),
    );
  }
}