/////////THISS PROJECT IS THE RESULT OF MY NON STOP EFFORTS AND HARD WORK OF ALMOST A YEAR 
///tHIS IS AHMED IBRAHIM ///////////AND THIS IS MY EMAIL FOR ANY JOB OPPORTUNITES//
///ahmedibrahim.skj@gmail.com

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/screens/StreakScreen.dart';
import 'package:meals/screens/categories.dart';
import 'package:meals/screens/leaderboard.dart';
import 'package:meals/widgets/home_view.dart';
import 'package:meals/widgets/main_drawer.dart';
import 'package:meals/providers/meals_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TabsScreen extends ConsumerStatefulWidget {
   final String token;
  const TabsScreen({super.key, required this.token});

  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int _selectedPageIndex = 0;
  late String _token;

  @override
  void initState() {
    super.initState();
    _token = widget.token;
  }

  // Future<void> _loadToken() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   setState(() {
  //     _token = prefs.getString('token');
  //   });
  // }

  void selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final meals = ref.watch(mealsProvider);

    final List<Map<String, dynamic>> pages = [
      {
        'page': CategoriesScreen(
          availableMeals: meals,
          token: _token,
        ),
        'title': 'Topics',
      },
      {
         'page':StreakScreen(token: _token??'dsfdsfdsf',), // Pass token to Profile screen
        'title': 'Streak',
      },
      {
       

         'page':  TabNavigationScreen(token: _token??'dfdsfdsf',),
        'title': 'Assessments',
      },
      {
       

         'page':  LeaderboardScreen(token: _token,),
        'title': 'LeaderBoard',
      },
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        title: Text(
          pages[_selectedPageIndex]['title'],
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 248, 197, 31),
        ),
      ),
      drawer: MainDrawer(onSelectScreen: (_) {}),
      body: pages[_selectedPageIndex]['page'],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color.fromARGB(255, 5, 5, 5),
        onTap: selectPage,
        currentIndex: _selectedPageIndex,
        selectedItemColor: Colors.yellow,
        unselectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.topic), label: 'Topics'),
          BottomNavigationBarItem(
              icon: Icon(Icons.grade), label: 'Streak'),
          BottomNavigationBarItem(
              icon: Icon(Icons.assessment), label: 'Assessments'),
              //  BottomNavigationBarItem(
              // icon: Icon(Icons.leaderboard), label: 'LeaderBoard'),
        ],
      ),
    );
  }
}
