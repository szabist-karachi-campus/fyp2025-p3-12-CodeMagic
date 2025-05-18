import 'package:flutter/material.dart';
import 'package:meals/screens/registration.dart';

class Getstarted extends StatelessWidget {
  const Getstarted({super.key, required this.select});
  final void Function() select;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        children: [
          // First screen
          Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 0, 16, 85),
                      Color.fromARGB(255, 5, 4, 5)
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Learn like a pro',
                        style: TextStyle(
                          fontSize: 40,
                          color: Colors.white,
                          decoration: TextDecoration.none,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Tackle big concepts and formulas.',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.yellow,
                          fontStyle: FontStyle.italic,
                          decoration: TextDecoration.none,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
              // Add an arrow on the right
              Positioned(
                right: 10,
                top: MediaQuery.of(context).size.height * 0.5,
                child: const Icon(
                  Icons.arrow_forward_ios,
                  size: 30,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          // Second screen
          Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 0, 16, 85),
                      Color.fromARGB(255, 5, 4, 5)
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Learn like a pro',
                        style: TextStyle(
                          fontSize: 40,
                          color: Colors.white,
                          decoration: TextDecoration.none,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Tackle big concepts and formulas.',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.yellow,
                          fontStyle: FontStyle.italic,
                          decoration: TextDecoration.none,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
              // Add an arrow on the right
              Positioned(
                right: 10,
                top: MediaQuery.of(context).size.height * 0.5,
                child: const Icon(
                  Icons.arrow_forward_ios,
                  size: 30,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          // Third screen
          Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 0, 16, 85),
                      Color.fromARGB(255, 5, 4, 5)
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        'Learn like a pro',
                        style: TextStyle(
                          fontSize: 40,
                          color: Colors.white,
                          decoration: TextDecoration.none,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Tackle big concepts and formulas.',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.yellow,
                          fontStyle: FontStyle.italic,
                          decoration: TextDecoration.none,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                // builder: (context) => const TabsScreen()),
                                builder: (context) => const Registration()),
                          );
                          // Action when "Get Started" button is pressed
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 20),
                          backgroundColor: const Color.fromRGBO(0, 49, 97, 1),
                        ),
                        child: const Text(
                          'Get Started',
                          style: TextStyle(
                              color: Color.fromARGB(255, 218, 184, 35)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
