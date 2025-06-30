import 'package:flutter/material.dart';
import 'package:meals/screens/leaderboard.dart';
import 'package:meals/screens/profile.dart';
import 'package:meals/screens/settings.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MainDrawer extends ConsumerStatefulWidget {
  const MainDrawer({super.key, required this.onSelectScreen});

  final void Function(String identifier) onSelectScreen;

  @override
  ConsumerState<MainDrawer> createState() => _MainDrawerState();
}

class _MainDrawerState extends ConsumerState<MainDrawer> {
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

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color.fromRGBO(0, 49, 97, 1),
        child: Column(
          children: [
            DrawerHeader(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                // gradient: LinearGradient(colors: [
                //   Theme.of(context).colorScheme.primaryContainer,
                //   Theme.of(context).colorScheme.primaryContainer.withOpacity(0.8)
                // ], begin: Alignment.topLeft, end: Alignment.bottomRight),
                gradient: LinearGradient(colors: [
                  Color.fromARGB(255, 3, 0, 45),
                  Color.fromARGB(255, 0, 39, 148),
                ], begin: Alignment.topLeft, end: Alignment.bottomRight),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.computer,
                    size: 48,
                    color: Color.fromRGBO(255, 244, 183, 1),
                  ),
                  
                  const SizedBox(
                    width: 18,
                  ),
                  Text('CodeMagic',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                            color: const Color.fromRGBO(255, 254, 183, 1),
                          )),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(
                Icons.supervised_user_circle,
                size: 26,
                color: Color.fromARGB(255, 226, 225, 214),
              ),
              title: Text(
                'Profile',
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: const Color.fromARGB(255, 226, 225, 214),
                      fontSize: 24,
                    ),
              ),
              onTap: () {
                // onSelectScreen('meals');
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                            Profile(token: _token as String)));
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.leaderboard,
                size: 26,
                color: Color.fromARGB(255, 226, 225, 214),
              ),
              title: Text(
                'LeaderBoard',
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: const Color.fromARGB(255, 226, 225, 214),
                      fontSize: 24,
                    ),
              ),
              onTap: () {
                // onSelectScreen('meals');
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>  LeaderboardScreen(token: _token as String,)));
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.settings,
                size: 26,
                color: Color.fromARGB(255, 226, 225, 214),
              ),
              title: Text(
                'Settings',
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: const Color.fromARGB(255, 226, 225, 214),
                      fontSize: 24,
                    ),
              ),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const HomeScreen()));
                // onSelectScreen('settings');
              },
            ),
          ],
        ),
      ),
    );
  }
}
