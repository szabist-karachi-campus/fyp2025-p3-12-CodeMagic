// import 'package:flutter/material.dart';
// import 'package:meals/screens/Project.dart';
// import 'package:meals/screens/QuizScreen.dart';
// import 'package:meals/screens/QuizScreen1.dart';

// class TabNavigationScreen extends StatelessWidget {
//    TabNavigationScreen({required this.token, super.key});
//   late String token;

//   @override
//   Widget build(BuildContext context) {
//    // late String token;
//     return DefaultTabController(
//       length: 3, // Number of tabs
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: const Color.fromARGB(255, 2, 49, 129),
//           title: const Text(
//             'Dashboard',
//             style: TextStyle(color: Colors.white),
//           ),
//           bottom: const TabBar(
//             indicatorColor: Colors.white,
//             labelColor: Colors.white,
//             unselectedLabelColor: Colors.white60,
//             tabs: [
//               Tab(text: 'Quiz 1', icon: Icon(Icons.quiz)),
//               Tab(text: 'Quiz 2', icon: Icon(Icons.help_outline)),
//               Tab(text: 'Final Project', icon: Icon(Icons.school)),
//             ],
//           ),
//         ),
        
//         body: TabBarView(
          
//           children: [
            
//             QuizScreen(token: token ,),
//             QuizScreen1(token: token,),
//             TicTacToeScreen(token: token,),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:meals/screens/Project.dart';
import 'package:meals/screens/QuizScreen.dart';
import 'package:meals/screens/QuizScreen1.dart';

class TabNavigationScreen extends StatelessWidget {
  TabNavigationScreen({required this.token, super.key});
  late String token;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(78), // Smaller height
          child: AppBar(
            backgroundColor: const Color.fromARGB(255, 2, 49, 129),
            automaticallyImplyLeading: false, // Hides the back button
            bottom: const TabBar(
              indicatorColor: Colors.white,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              tabs: [
                Tab(text: 'Quiz 1', icon: Icon(Icons.quiz)),
                Tab(text: 'Quiz 2', icon: Icon(Icons.help_outline)),
                Tab(text: 'Final Project', icon: Icon(Icons.school)),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            QuizScreen(token: token),
            QuizScreen1(token: token),
            TicTacToeScreen(token: token),
          ],
        ),
      ),
    );
  }
}
