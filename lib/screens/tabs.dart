// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:meals/screens/categories.dart';
// import 'package:meals/screens/leaderboard.dart';
// import 'package:meals/screens/profile.dart';
// import 'package:meals/widgets/config.dart';
// import 'package:meals/widgets/main_drawer.dart';
// import 'package:meals/providers/meals_provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'loginPage.dart';

// class TabsScreen extends ConsumerStatefulWidget {
//   const TabsScreen({super.key});

//   @override
//   ConsumerState<TabsScreen> createState() => _TabsScreenState();
// }

// class _TabsScreenState extends ConsumerState<TabsScreen> {
//   int _selectedPageIndex = 0;
//   late SharedPreferences prefs;
//   //final myToken;
//   // ignore: prefer_typing_uninitialized_variables

//   void selectPage(int index) {
//     setState(() {
//       _selectedPageIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final meals = ref.watch(mealsProvider);
//     var response =  http.post(Uri.parse(login),
//          headers: {"Content-Type": "application/json"},
//            body: jsonEncode(reqBody));

//        var jsonResponse = jsonDecode(response.body);

//       var myToken = jsonResponse['token'];
//         prefs.setString('token', myToken);

//     // Configure pages and titles
//     final List<Map<String, dynamic>> pages = [
//       {
//         'page': CategoriesScreen(
//           availableMeals: meals,
//         ),
//         'title': 'Topics',
//       },
//       {
//         'page':  const Profile(token: 'myToken',),
//         'title': 'Profile',
//       },
//       {
//         'page': const LeaderBoardScreen(),
//         'title': 'LeaderBoard',
//       },
//     ];

//     return Scaffold(
//       backgroundColor: const Color.fromRGBO(255, 244, 183, 1),
//       appBar: AppBar(
//         title: Text(
//           pages[_selectedPageIndex]['title'],
//           style: const TextStyle(color: Colors.white),
//         ),
//         backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
//         iconTheme: const IconThemeData(
//           color: Color.fromARGB(
//               255, 248, 197, 31), // Set the color of the drawer icon here
//         ),
//       ),
//       drawer: MainDrawer(
//         onSelectScreen: (identifier) {},
//       ),
//       body: pages[_selectedPageIndex]['page'],
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: const Color.fromRGBO(0, 106, 103, 1),
//         onTap: selectPage,
//         currentIndex: _selectedPageIndex,
//         selectedItemColor: Colors.yellow,
//         unselectedItemColor: Colors.white,
//         items: [
//           BottomNavigationBarItem(
//             icon: AnimatedSwitcher(
//               duration: const Duration(milliseconds: 300),
//               transitionBuilder: (child, animation) => ScaleTransition(
//                 scale: animation,
//                 child: child,
//               ),
//               child: Icon(
//                 _selectedPageIndex == 0
//                     ? Icons.topic
//                     : Icons.topic_outlined, // Different icon for animation
//                 key: ValueKey(_selectedPageIndex == 0),
//               ),
//             ),
//             label: 'Topics',
//           ),
//           BottomNavigationBarItem(
//             icon: AnimatedSwitcher(
//               duration: const Duration(milliseconds: 300),
//               transitionBuilder: (child, animation) => RotationTransition(
//                 turns: animation,
//                 child: child,
//               ),
//               child: Icon(
//                 _selectedPageIndex == 1
//                     ? Icons.verified_user
//                     : Icons.verified_user_outlined,
//                 key: ValueKey(_selectedPageIndex == 1),
//               ),
//             ),
//             label: 'Profile',
//           ),
//           BottomNavigationBarItem(
//             icon: AnimatedSwitcher(
//               duration: const Duration(milliseconds: 300),
//               transitionBuilder: (child, animation) => RotationTransition(
//                 turns: animation,
//                 child: child,
//               ),
//               child: Icon(
//                 _selectedPageIndex == 2
//                     ? Icons.leaderboard
//                     : Icons.leaderboard_outlined,
//                 key: ValueKey(_selectedPageIndex == 2),
//               ),
//             ),
//             label: 'LeaderBoard',
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/screens/StreakScreen.dart';
import 'package:meals/screens/categories.dart';
import 'package:meals/widgets/home_view.dart';
import 'package:meals/widgets/main_drawer.dart';
import 'package:meals/providers/meals_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key, required token});

  @override
  ConsumerState<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends ConsumerState<TabsScreen> {
  int _selectedPageIndex = 0;
  String? _token;

  @override
  void initState() {
    super.initState();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _token = prefs.getString('token');
    });
  }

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
          token: _token ?? '',
        ),
        'title': 'Topics',
      },
      {
         'page':StreakScreen(token: _token??'dsfdsfdsf',), // Pass token to Profile screen
        'title': 'Streak',
      },
      {
        // 'page': const LeaderBoardScreen(),
        // 'title': 'LeaderBoard',

         'page':  HomePage(),
        'title': 'HomePage',
      },
    ];

    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 244, 183, 1),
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
        backgroundColor: const Color.fromRGBO(0, 106, 103, 1),
        onTap: selectPage,
        currentIndex: _selectedPageIndex,
        selectedItemColor: Colors.yellow,
        unselectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.topic), label: 'Topics'),
          BottomNavigationBarItem(
              icon: Icon(Icons.repeat), label: 'Streak'),
          BottomNavigationBarItem(
              icon: Icon(Icons.leaderboard), label: 'LeaderBoard'),
        ],
      ),
    );
  }
}
