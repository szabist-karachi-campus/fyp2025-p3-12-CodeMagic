// // import 'package:flutter/material.dart';
// // import 'package:meals/screens/loginPage.dart';
// // import 'package:shared_preferences/shared_preferences.dart';

// // class HomeScreen extends StatelessWidget {
// //   const HomeScreen({super.key});

// //   Future<void> logout(BuildContext context) async {
// //     // Clear user session data stored in SharedPreferences
// //     SharedPreferences prefs = await SharedPreferences.getInstance();
// //     await prefs
// //         .clear(); // Clears all stored data, effectively ending the session

// //     // Show a message or navigate back to login screen
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       const SnackBar(content: Text("Logged out successfully!")),
// //     );

// //     // Navigate back to the login screen, removing all previous routes
// //     Navigator.pushAndRemoveUntil(
// //       context,
// //       MaterialPageRoute(
// //           builder: (context) => SignInPage(
// //                 token: () {},
// //               )),
// //       (route) => false, // Remove all previous routes
// //     );
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text(
// //           'Settings',
// //           style: TextStyle(color: Colors.white),
// //         ),
// //         backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back),
// //           color: Colors.white, // Back button color set to white
// //           onPressed: () {
// //             Navigator.pop(context);
// //           },
// //         ),
// //       ),
// //       body: Center(
// //         child: TextButton(
// //           onPressed: () => logout(context),
// //           child: Container(
// //             padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
// //             decoration: BoxDecoration(
// //               color: const Color.fromARGB(255, 2, 49, 129),
// //               borderRadius: BorderRadius.circular(12),
// //               boxShadow: [
// //                 const BoxShadow(
// //                   color: Colors.white,
// //                   offset: Offset(-4, -4),
// //                   blurRadius: 6,
// //                 ),
// //                 BoxShadow(
// //                   color: Colors.grey.shade600,
// //                   offset: const Offset(4, 4),
// //                   blurRadius: 6,
// //                 ),
// //               ],
// //             ),
// //             child: const Text(
// //               "Log out",
// //               style: TextStyle(
// //                 fontSize: 16,
// //                 fontWeight: FontWeight.bold,
// //                 color: Colors.white,
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }









// import 'package:flutter/material.dart';
// import 'package:meals/screens/loginPage.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   Future<void> logout(BuildContext context) async {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text("Confirm Logout"),
//           content: const Text("Are you sure you want to log out?"),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop(); // Close the dialog
//               },
//               child: const Text("Cancel"),
//             ),
//             TextButton(
//               onPressed: () async {
//                 Navigator.of(context).pop(); // Close the dialog

//                 // Clear SharedPreferences
//                 SharedPreferences prefs = await SharedPreferences.getInstance();
//                 await prefs.clear();

//                 // Show logout message
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text("Logged out successfully!")),
//                 );

//                 // Navigate to login screen and remove all previous routes
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => SignInPage(
//                       token: () {},
//                     ),
//                   ),
//                   (route) => false,
//                 );
//               },
//               child: const Text("OK"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           'Settings',
//           style: TextStyle(color: Colors.white),
//         ),
//         backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           color: Colors.white,
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: Center(
//         child: TextButton(
//           onPressed: () => logout(context),
//           child: Container(
//             padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
//             decoration: BoxDecoration(
//               color: const Color.fromARGB(255, 2, 49, 129),
//               borderRadius: BorderRadius.circular(12),
//               boxShadow: [
//                 const BoxShadow(
//                   color: Colors.white,
//                   offset: Offset(-4, -4),
//                   blurRadius: 6,
//                 ),
//                 BoxShadow(
//                   color: Colors.grey.shade600,
//                   offset: const Offset(4, 4),
//                   blurRadius: 6,
//                 ),
//               ],
//             ),
//             child: const Text(
//               "Log out",
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:meals/screens/loginPage.dart';
// import 'package:meals/widgets/notification.dart';
// import 'package:provider/provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   @override
//   void initState() {
//     super.initState();
//     Provider.of<NotificationService>(context, listen: false).initialize();
//   }

//   Future<void> logout(BuildContext context) async {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text("Confirm Logout"),
//           content: const Text("Are you sure you want to log out?"),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop(); // Close dialog
//               },
//               child: const Text("Cancel"),
//             ),
//             TextButton(
//               onPressed: () async {
//                 Navigator.of(context).pop(); // Close dialog

//                 // Clear SharedPreferences
//                 SharedPreferences prefs = await SharedPreferences.getInstance();
//                 await prefs.clear();

//                 // Show logout message
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text("Logged out successfully!")),
//                 );

//                 // Navigate to login screen and remove all routes
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => SignInPage(token: () {}),
//                   ),
//                   (route) => false,
//                 );
//               },
//               child: const Text("OK"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final notificationService = Provider.of<NotificationService>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Settings & Notifications', style: TextStyle(color: Colors.white)),
//         backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           color: Colors.white,
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ElevatedButton(
//               onPressed: () => notificationService.scheduledNotification(),
//               child: const Text('Scheduled Notification'),
//             ),
//             ElevatedButton(
//               onPressed: () => notificationService.instantNofitication(),
//               child: const Text('Instant Notification'),
//             ),
//             ElevatedButton(
//               onPressed: () => notificationService.cancelNotification(),
//               child: const Text('Cancel Notification'),
//             ),
//             const SizedBox(height: 40),
//             TextButton(
//               onPressed: () => logout(context),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
//                 decoration: BoxDecoration(
//                   color: const Color.fromARGB(255, 2, 49, 129),
//                   borderRadius: BorderRadius.circular(12),
//                   boxShadow: [
//                     const BoxShadow(
//                       color: Colors.white,
//                       offset: Offset(-4, -4),
//                       blurRadius: 6,
//                     ),
//                     BoxShadow(
//                       color: Colors.grey.shade600,
//                       offset: const Offset(4, 4),
//                       blurRadius: 6,
//                     ),
//                   ],
//                 ),
//                 child: const Text(
//                   "Log out",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:meals/screens/loginPage.dart';
// import 'package:meals/widgets/notification.dart';
// import 'package:provider/provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   bool isNotificationOn = false;

//   @override
//   void initState() {
//     super.initState();
//     Provider.of<NotificationService>(context, listen: false).initialize();
//   }

//   Future<void> logout(BuildContext context) async {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text("Confirm Logout"),
//           content: const Text("Are you sure you want to log out?"),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text("Cancel"),
//             ),
//             TextButton(
//               onPressed: () async {
//                 Navigator.of(context).pop();

//                 SharedPreferences prefs = await SharedPreferences.getInstance();
//                 await prefs.clear();

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text("Logged out successfully!")),
//                 );

//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(builder: (context) => SignInPage(token: () {})),
//                   (route) => false,
//                 );
//               },
//               child: const Text("OK"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void handleToggle(bool value, NotificationService service) {
//     setState(() => isNotificationOn = value);

//     if (value) {
//       service.instantNofitication();
//       service.scheduledNotification();
//     } else {
//       service.cancelNotification();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final notificationService = Provider.of<NotificationService>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Settings & Notifications', style: TextStyle(color: Colors.white)),
//         backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           color: Colors.white,
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text(
//               'Turn on notifications for daily reminders to maintain consistent learning!',
              
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 10),
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               decoration: BoxDecoration(
//                 color: isNotificationOn ? Colors.blue[50] : Colors.grey[200],
//                 borderRadius: BorderRadius.circular(30),
//                 boxShadow: [
//                   BoxShadow(
//                     color: isNotificationOn ? Colors.blue.shade200 : Colors.grey,
//                     blurRadius: 10,
//                     offset: const Offset(0, 5),
//                   )
//                 ],
//               ),
//               child: Switch.adaptive(
//                 activeColor: Colors.blue,
//                 inactiveThumbColor: Colors.grey,
//                 value: isNotificationOn,
//                 onChanged: (val) => handleToggle(val, notificationService),
//               ),
//             ),
//             const SizedBox(height: 40),
//             TextButton(
//               onPressed: () => logout(context),
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
//                 decoration: BoxDecoration(
//                   color: const Color.fromARGB(255, 2, 49, 129),
//                   borderRadius: BorderRadius.circular(12),
//                   boxShadow: [
//                     const BoxShadow(
//                       color: Colors.white,
//                       offset: Offset(-4, -4),
//                       blurRadius: 6,
//                     ),
//                     BoxShadow(
//                       color: Colors.grey.shade600,
//                       offset: const Offset(4, 4),
//                       blurRadius: 6,
//                     ),
//                   ],
//                 ),
//                 child: const Text(
//                   "Log out",
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }





// import 'package:flutter/material.dart';
// import 'package:meals/screens/loginPage.dart';
// import 'package:meals/widgets/notification.dart';
// import 'package:provider/provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   bool isNotificationOn = false;

//   @override
//   void initState() {
//     super.initState();
//     Provider.of<NotificationService>(context, listen: false).initialize();
//   }

//   Future<void> logout(BuildContext context) async {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text("Confirm Logout"),
//           content: const Text("Are you sure you want to log out?"),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: const Text("Cancel"),
//             ),
//             TextButton(
//               onPressed: () async {
//                 Navigator.of(context).pop();
//                 SharedPreferences prefs = await SharedPreferences.getInstance();
//                 await prefs.clear();

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text("Logged out successfully!")),
//                 );

//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(builder: (context) => SignInPage(token: () {})),
//                   (route) => false,
//                 );
//               },
//               child: const Text("OK"),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void handleToggle(bool value, NotificationService service) {
//     setState(() => isNotificationOn = value);

//     if (value) {
//       service.instantNofitication();
//       service.scheduledNotification();
//     } else {
//       service.cancelNotification();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final notificationService = Provider.of<NotificationService>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Settings & Notifications', style: TextStyle(color: Colors.white)),
//         backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           color: Colors.white,
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               '🧠 Learning Streak Reminders',
//               style: TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Color.fromRGBO(0, 11, 88, 1),
//               ),
//             ),
//             const SizedBox(height: 10),
//             const Text(
//               'Turn on daily notifications to keep your learning streak alive. Stay consistent, stay ahead!',
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.black87,
//                 height: 1.4,
//               ),
//             ),
//             const SizedBox(height: 30),
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//               decoration: BoxDecoration(
//                 color: isNotificationOn ? Colors.blue.shade50 : Colors.grey.shade200,
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: isNotificationOn ? Colors.blue.shade100 : Colors.grey.shade400,
//                     blurRadius: 8,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     isNotificationOn ? "Notifications On" : "Notifications Off",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: isNotificationOn ? Colors.blue.shade700 : Colors.grey.shade700,
//                     ),
//                   ),
//                   Switch.adaptive(
//                     activeColor: Colors.blue,
//                     inactiveThumbColor: Colors.grey,
//                     value: isNotificationOn,
//                     onChanged: (val) => handleToggle(val, notificationService),
//                   ),
//                 ],
//               ),
//             ),
//             const Spacer(),
//             Center(
//               child: TextButton(
//                 onPressed: () => logout(context),
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
//                   decoration: BoxDecoration(
//                     color: const Color.fromARGB(255, 2, 49, 129),
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       const BoxShadow(
//                         color: Colors.white,
//                         offset: Offset(-4, -4),
//                         blurRadius: 6,
//                       ),
//                       BoxShadow(
//                         color: Colors.grey.shade600,
//                         offset: const Offset(4, 4),
//                         blurRadius: 6,
//                       ),
//                     ],
//                   ),
//                   child: const Text(
//                     "Log out",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:meals/screens/loginPage.dart';
import 'package:meals/widgets/notification.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isNotificationOn = false;

  @override
  void initState() {
    super.initState();
    Provider.of<NotificationService>(context, listen: false).initialize();
    _loadNotificationPreference(); // load saved switch state
  }

  Future<void> _loadNotificationPreference() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? savedState = prefs.getBool('isNotificationOn');
    if (savedState != null) {
      setState(() {
        isNotificationOn = savedState;
      });
    }
  }

  Future<void> logout(BuildContext context) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirm Logout"),
          content: const Text("Are you sure you want to log out?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                SharedPreferences prefs = await SharedPreferences.getInstance();
                await prefs.clear();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logged out successfully!")),
                );

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => SignInPage(token: () {})),
                  (route) => false,
                );
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  void handleToggle(bool value, NotificationService service) async {
    setState(() => isNotificationOn = value);

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isNotificationOn', value);

    if (value) {
      service.instantNofitication();
      service.scheduledNotification();
    } else {
      service.cancelNotification();
    }
  }

  @override
  Widget build(BuildContext context) {
    final notificationService = Provider.of<NotificationService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings & Notifications', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🧠 Learning Streak Reminders',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromRGBO(0, 11, 88, 1),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Turn on daily notifications to keep your learning streak alive. Stay consistent, stay ahead!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: isNotificationOn ? Colors.blue.shade50 : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: isNotificationOn ? Colors.blue.shade100 : Colors.grey.shade400,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isNotificationOn ? "Notifications On" : "Notifications Off",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isNotificationOn ? Colors.blue.shade700 : Colors.grey.shade700,
                    ),
                  ),
                  Switch.adaptive(
                    activeColor: Colors.blue,
                    inactiveThumbColor: Colors.grey,
                    value: isNotificationOn,
                    onChanged: (val) => handleToggle(val, notificationService),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Center(
              child: TextButton(
                onPressed: () => logout(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 2, 49, 129),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      const BoxShadow(
                        color: Colors.white,
                        offset: Offset(-4, -4),
                        blurRadius: 6,
                      ),
                      BoxShadow(
                        color: Colors.grey.shade600,
                        offset: const Offset(4, 4),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: const Text(
                    "Log out",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
