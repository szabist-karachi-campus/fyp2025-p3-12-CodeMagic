// import 'package:flutter/material.dart';
// import 'package:meals/quiz.dart';
// import 'package:meals/screens/Project.dart';

// import 'package:meals/screens/meals.dart';
// import 'package:meals/src/dummy_data.dart';
// import 'package:meals/widgets/category_grid_item.dart';
// import 'package:meals/widgets/category.dart';
// import 'package:meals/widgets/meal.dart';

// class CategoriesScreen extends StatefulWidget {
//   const CategoriesScreen(
//       {super.key,
//       //required this.onToggleFavorite,

//       required this.availableMeals});

//   //final void Function(Meal meal) onToggleFavorite;
//   final List<Meal> availableMeals;

//   @override
//   State<CategoriesScreen> createState() => _CategoriesScreenState();
// }

// class _CategoriesScreenState extends State<CategoriesScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   // late String email;

//   // void initState1() {
//   //   super.initState();
//   //   Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);

//   //   email = jwtDecodedToken['email'];
//   // }

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 300),
//       lowerBound: 0,
//       upperBound: 1,
//     );
//     _animationController.forward();
//   }

//   @override
//   void dispose() {
//     // TODO: implement dispose
//     super.dispose();
//   }

//   void _selectCategory(BuildContext context, Category category) {
//     final filteredMeals = widget.availableMeals
//         .where((meal) => meal.categories.contains(category.id))
//         .toList();

//     Navigator.push(
//         context,
//         MaterialPageRoute(
//             builder: (context) => MealsScreen(
//                   title: category.title,
//                   meals: filteredMeals,
//                   // onToggleFavorite: onToggleFavorite,
//                 )));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//         animation: _animationController,
//         child: GridView(
//           padding: const EdgeInsets.all(24),
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 1,
//               childAspectRatio: 6 / 2,
//               crossAxisSpacing: 10,
//               mainAxisSpacing: 10),
//           children: [
//             ElevatedButton(
//                 onPressed: () {
//                   Navigator.push(context,
//                       MaterialPageRoute(builder: (context) => const Quiz()));
//                 },
//                 child: const Text('Quiz1')),
//             ElevatedButton(
//                 onPressed: () {
//                   Navigator.push(context,
//                       MaterialPageRoute(builder: (context) => const Quiz()));
//                 },
//                 child: const Text('Quiz2')),
//             ElevatedButton(
//                 onPressed: () {
//                   Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) => const TicTacToeScreen()));
//                 },
//                 child: const Text('Project')),
//             const SizedBox(
//               height: 80,
//             ),
//             for (final category in availableCategories)
//               CategoryGridItem(
//                 category: category,
//                 onselectCategory: () {
//                   _selectCategory(context, category);
//                 },
//               ),
//           ],
//         ),
//         builder: (context, child) => SlideTransition(
//               position: Tween(
//                 begin: const Offset(0, 0.3),
//                 end: const Offset(0, 0),
//               ).animate(CurvedAnimation(
//                   parent: _animationController, curve: Curves.easeInOut)),
//               child: child,
//             ));
//   }
// }

import 'package:flutter/material.dart';
import 'package:meals/screens/Project.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/src/dummy_data.dart';
import 'package:meals/widgets/category_grid_item.dart';
import 'package:meals/widgets/category.dart';
import 'package:meals/widgets/meal.dart';
import 'package:meals/screens/QuizScreen.dart';
import 'package:meals/screens/QuizScreen1.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CategoriesScreen extends StatefulWidget {
  final String token;
 
  const CategoriesScreen({super.key, required this.availableMeals ,required this.token});

  final List<Meal> availableMeals;

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen>

    with SingleTickerProviderStateMixin {
late AnimationController _animationController;
  //late VideoPlayerController _videoController;

 late String _token;



//  Future<void> _loadToken() async {
//    Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) =>  QuizScreen1(token: _token ,)),
//                   );
//   }





  @override
  void initState() {
     _token= widget.token;
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      lowerBound: 0,
      upperBound: 1,
    );
    _animationController.forward();


/////////////////////////////////////////////////////////////IMPORTANT//////////////////
  //   // Initialize the video controller
  //   _videoController = VideoPlayerController.asset('lib/assets/videos/3.mp4')
  //     ..initialize().then((_) {
  //       setState(() {});
  //       _videoController.setLooping(true);
  //       _videoController.play();
  //     });
  
   }

  /////////////////////////////////////////////////////////////IMPORTANT//////////////////

  @override
  void dispose() {
  //  _videoController.dispose();
    super.dispose();
  }

  void _selectCategory(BuildContext context, Category category) {
    final filteredMeals = widget.availableMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MealsScreen(
          title: category.title,
          meals: filteredMeals,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        /////////////////////////////////////////////////////////////IMPORTANT//////////////////
        // Video background
        // Positioned.fill(
        //   child: _videoController.value.isInitialized
        //       ? FittedBox(
        //           fit: BoxFit.cover,
        //           child: SizedBox(
        //             width: _videoController.value.size.width,
        //             height: _videoController.value.size.height,
        //             child: VideoPlayer(_videoController),
        //           ),
        //         )
        //       : const Center(child: CircularProgressIndicator()),
        // ),
        // AnimatedBuilder for other UI elements

        /////////////////////////////////////////////////////////////IMPORTANT//////////////////
        AnimatedBuilder(
          animation: _animationController,
          child: GridView(
            padding: const EdgeInsets.all(24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              childAspectRatio: 4 / 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            children: [
//               TextButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => QuizScreen(token: _token ,)),
//                   );
//                 },
//                 child: Container(
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 40, horizontal: 120),
//                   decoration: BoxDecoration(
//                     color: const Color.fromARGB(255, 2, 49, 129),
//                     borderRadius: BorderRadius.circular(16),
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
//                     "Quiz 1",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//               TextButton(
//                 onPressed: () {
                  
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) =>  QuizScreen1(token: _token ,)),
//                   );
//                 },
//                 child: Container(
//                   padding:
//                       const EdgeInsets.symmetric(vertical: 40, horizontal: 120),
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
//                     "Quiz 2",
//                     style: TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ElevatedButton(
//   style: ElevatedButton.styleFrom(
//     backgroundColor: const Color.fromARGB(255, 2, 49, 129), // blue background
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.circular(16), // rounded corners
//     ),
//     padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
//      // optional padding
//   ),
//   onPressed: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => TicTacToeScreen(token: _token ,),
//       ),
//     );
//   },
//   child: const Text(
//     'Project',
//     style: TextStyle(
//       fontSize: 16,
//       fontWeight: FontWeight.bold,
//       color: Colors.white,
//     ),
//   ),
// ),

              // const SizedBox(
              //   height: 80,
              // ),
              for (final category in availableCategories)
                CategoryGridItem(
                  category: category,
                  onselectCategory: () {
                    _selectCategory(context, category);
                  },
                ),
            ],
          ),
          builder: (context, child) => SlideTransition(
            position: Tween(
              begin: const Offset(0, 0.3),
              end: const Offset(0, 0),
            ).animate(
              CurvedAnimation(
                parent: _animationController,
                curve: Curves.easeInOut,
              ),
            ),
            child: child,
          ),
        ),
      ],
    );
  }
}
