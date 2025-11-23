import 'package:flutter/material.dart';
import 'package:ui_flutter_pro/models/bn_screen.dart';
import 'package:ui_flutter_pro/screens/bn_screens/home_screen.dart';
import 'package:ui_flutter_pro/screens/bn_screens/articles_screen.dart';
import 'package:ui_flutter_pro/screens/bn_screens/favorite_screen.dart';
import 'package:ui_flutter_pro/screens/bn_screens/settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<BnScreen> _bnScreen = <BnScreen>[
    const BnScreen(title: 'Home', widget: HomeScreen()),
    const BnScreen(title: 'Favorite', widget: FavoriteScreen()),
    const BnScreen(title: 'Articles', widget: ArticlesScreen()),
    const BnScreen(title: 'Settings', widget: SettingsScreen()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_bnScreen[_currentIndex].title)),
      body: _bnScreen[_currentIndex].widget,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (int value) {
          print(value);
          setState(() {
            _currentIndex = value;
          });
        },
        currentIndex: _currentIndex,

        // type: BottomNavigationBarType.shifting,  //  as Tiktok تغيير خلفية عند تغيير الخيار
        // showSelectedLabels: true,
        // showUnselectedLabels: false,

        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 10,

        selectedItemColor: Colors.blue.shade400,  // اذا كانت لحالها تغير الايقونة واسمها اما ان وجتد خاصية الثيم تكتفي بتغيرر الاسم
        selectedIconTheme: IconThemeData(  // تقوم بتغيير لون الايقونة
          color: Colors.blue,
        ),
        selectedFontSize: 14,  // by defulte

        unselectedItemColor: Colors.grey.shade400,
        unselectedIconTheme: IconThemeData(
          color: Colors.grey
        ),
        unselectedFontSize: 12,  // by defulte

        iconSize: 24,

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
            backgroundColor: Colors.green,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_outlined),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorite',
            backgroundColor: Colors.blue,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.article_outlined),
            activeIcon: Icon(Icons.article),
            label: 'Articles',
            backgroundColor: Colors.pink,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Settings',
            backgroundColor: Colors.orange,
          ),
        ],
      ),
    );
  }
}
