// import 'package:flutter/material.dart';
// import 'package:meals/screens/loginPage.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   Future<void> logout(BuildContext context) async {
//     // Clear user session data stored in SharedPreferences
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs
//         .clear(); // Clears all stored data, effectively ending the session

//     // Show a message or navigate back to login screen
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Logged out successfully!")),
//     );

//     // Navigate back to the login screen, removing all previous routes
//     Navigator.pushAndRemoveUntil(
//       context,
//       MaterialPageRoute(
//           builder: (context) => SignInPage(
//                 token: () {},
//               )),
//       (route) => false, // Remove all previous routes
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
//           color: Colors.white, // Back button color set to white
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









import 'package:flutter/material.dart';
import 'package:meals/screens/loginPage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> logout(BuildContext context) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Confirm Logout"),
          content: const Text("Are you sure you want to log out?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop(); // Close the dialog

                // Clear SharedPreferences
                SharedPreferences prefs = await SharedPreferences.getInstance();
                await prefs.clear();

                // Show logout message
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logged out successfully!")),
                );

                // Navigate to login screen and remove all previous routes
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SignInPage(
                      token: () {},
                    ),
                  ),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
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
    );
  }
}
