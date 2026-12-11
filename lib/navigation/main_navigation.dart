import 'package:flutter/material.dart';
import 'package:flutter_skinova_/History/history.dart';
import 'package:flutter_skinova_/HomePage/home.dart';
import 'package:flutter_skinova_/Learn/learn.dart';
import 'package:flutter_skinova_/Profile/profile.dart';
import 'package:flutter_skinova_/Scan/Scan.dart';

/// Shared bottom navigation bar used across all Skinova screens.
class SkinovaBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const SkinovaBottomNavigationBar({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  static const Color _primaryColor = Color(0xFF451329);

  void _handleDefaultNavigation(BuildContext context, int index) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => MainNavigation(initialIndex: index),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: _primaryColor,
      unselectedItemColor: Colors.black54,
      selectedFontSize: 9,
      unselectedFontSize: 9,
      elevation: 5,
      onTap: (index) {
        if (onTap != null) {
          onTap!(index);
          return;
        }
        _handleDefaultNavigation(context, index);
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined, size: 18),
          activeIcon: Icon(Icons.home, size: 18),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.center_focus_weak, size: 18),
          activeIcon: Icon(Icons.center_focus_strong, size: 18),
          label: "Scan",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history, size: 18),
          label: "History",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.menu_book_outlined, size: 18),
          activeIcon: Icon(Icons.menu_book, size: 18),
          label: "Learn",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline, size: 18),
          activeIcon: Icon(Icons.person, size: 18),
          label: "Profile",
        ),
      ],
    );
  }
}

/// Hosts the five primary bottom-navigation tabs while preserving each tab's state.
class MainNavigation extends StatefulWidget {
  final int initialIndex;

  const MainNavigation({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex.clamp(0, 4);
  }

  void _selectTab(int index) {
    if (index == _selectedIndex) return;
    setState(() {
      _selectedIndex = index.clamp(0, 4);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomePage(
        showBottomNav: false,
        onSelectTab: _selectTab,
      ),
      const Scan(showBottomNav: false),
      const History(showBottomNav: false),
      const Learn(showBottomNav: false),
      const Profile(showBottomNav: false),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: SkinovaBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _selectTab,
      ),
    );
  }
}
