// // import 'package:flutter/material.dart';
// // import 'package:meals/widgets/meal.dart';

// // class InfoScreen extends StatelessWidget {
// //   const InfoScreen(
// //       {super.key, required this.meal //,required this.onToggleFavorite
// //       });

// //   //final String title;
// //   // final List<Meal> meals = [];
// //   final Meal meal;
// //   // final void Function(Meal meal) onToggleFavorite;

// //   // void _selectMeal(BuildContext context ,Meal meal){
// //   //     final filteredMeals = dummyMeals
// //   //       .where((meal) => meal.categories.contains(meal.id))
// //   //       .toList();
// //   // }

// //   // if (meals.isEmpty) {
// //   //   content = Center(
// //   //     child: Column(
// //   //       mainAxisSize: MainAxisSize.min,
// //   //       children: [
// //   //         Text(
// //   //           'koi text nhi haega',
// //   //           style: Theme.of(context).textTheme.headlineLarge!.copyWith(
// //   //                 color: Theme.of(context).colorScheme.onSurface,
// //   //               ),
// //   //         ),
// //   //         const SizedBox(
// //   //           height: 16,
// //   //         ),
// //   //         Text(
// //   //           'Try selecting a different meal!',
// //   //           style: Theme.of(context).textTheme.bodyLarge!.copyWith(
// //   //                 color: Theme.of(context).colorScheme.onSurface,
// //   //               ),
// //   //         )
// //   //       ],
// //   //     ),
// //   //   );
// //   // }
// //   @override
// //   Widget build(BuildContext context) {
// //     //final favoriteMeals = ref.watch(favoriteMealsProvider);---------------------------MAYBE

// //     // final isFavorite = favoriteMeals.contains(meal);

// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text(meal.title),
// //         // actions: [
// //         //   IconButton(
// //         //       onPressed: () {
// //         //         // onToggleFavorite(meal);
// //         //         final wasAdded = ref
// //         //             .read(favoriteMealsProvider.notifier)
// //         //             .toggleMealFavoriteStatus(meal);
// //         //         ScaffoldMessenger.of(context).clearSnackBars();
// //         //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(
// //         //           content: Text(wasAdded ? 'Meal added' : 'Meal removed'),
// //         //         ));
// //         //       },
// //         //       icon: const Icon(Icons.star)),
// //         // ],
// //       ),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             Image.network(
// //               meal.imageUrl,
// //               height: 300,
// //               width: double.infinity,
// //               fit: BoxFit.cover,
// //             ),
// //             const SizedBox(
// //               height: 14,
// //             ),
// //             Text(
// //               'Topic',
// //               style: Theme.of(context).textTheme.titleLarge!.copyWith(
// //                     color: Theme.of(context).colorScheme.primary,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //             ),
// //             const SizedBox(
// //               height: 10,
// //             ),
// //             for (final ingredient in meal.theory)
// //               Text(
// //                 ingredient,
// //                 style: Theme.of(context).textTheme.bodyMedium!.copyWith(
// //                       color: Theme.of(context).colorScheme.onSurface,
// //                     ),
// //               ),
// //             const SizedBox(
// //               height: 24,
// //             ),
// //             Text(
// //               'Overview',
// //               style: Theme.of(context).textTheme.titleLarge!.copyWith(
// //                     color: Theme.of(context).colorScheme.primary,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //             ),
// //             const SizedBox(
// //               height: 10,
// //             ),
// //             for (final step in meal.details)
// //               Padding(
// //                 padding: const EdgeInsets.symmetric(
// //                   horizontal: 12,
// //                   vertical: 8,
// //                 ),
// //                 child: Text(
// //                   step,
// //                   textAlign: TextAlign.center,
// //                   style: Theme.of(context).textTheme.bodyMedium!.copyWith(
// //                         color: Theme.of(context).colorScheme.onSurface,
// //                       ),
// //                 ),
// //               ),
// //             //  SizedBox(
// //             //   width: 600,
// //             //   height: 500,

// //             //  ),
// //           ],
// //         ),
// //       ),
// //     );
// //     //body: content,
// //     //
// //     // Column(
// //     //   children: [
// //     //     for (final Meal in meals) MealsScreen(title: title, meals: meals)
// //     //   ],
// //     // ),
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';
// import 'package:meals/widgets/meal.dart';

// class InfoScreen extends StatefulWidget {
//   const InfoScreen({super.key, required this.meal});

//   final Meal meal;

//   @override
//   _InfoScreenState createState() => _InfoScreenState();
// }

// class _InfoScreenState extends State<InfoScreen> {
//   late VideoPlayerController _controller;
//   final bool _isPlaying = true;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize the video player controller with the video URL
//     _controller = VideoPlayerController.network(widget.meal.videoUrl)
//       ..initialize().then((_) {
//         setState(() {}); // Update UI once the video is initialized
//       });
//   }

//   @override
//   void dispose() {
//     _controller.dispose(); // Dispose of the video player controller
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.meal.title),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Display the image
//             Image.network(
//               widget.meal.imageUrl,
//               height: 300,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//             const SizedBox(height: 100),

//             // Display the video if it's initialized
//             if (_controller.value.isInitialized)
//               Column(
//                 children: [
//                   AspectRatio(
//                     aspectRatio: _controller.value.aspectRatio,
//                     child: VideoPlayer(_controller),
//                   ),
//                   IconButton(
//                     icon: Icon(
//                       _controller.value.isPlaying
//                           ? Icons.pause
//                           : Icons.play_arrow,
//                     ),
//                     onPressed: () {
//                       setState(() {
//                         _controller.value.isPlaying
//                             ? _controller.pause()
//                             : _controller.play();
//                       });
//                     },
//                   ),
//                 ],
//               ),
//             const SizedBox(height: 40),

//             // Topic section
//             Text(
//               'Topic',
//               style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                     color: Theme.of(context).colorScheme.primary,
//                     fontWeight: FontWeight.bold,
//                   ),
//             ),
//             const SizedBox(height: 10),

//             // Theory section
//             for (final ingredient in widget.meal.theory)
//               Text(
//                 ingredient,
//                 style: Theme.of(context).textTheme.bodyMedium!.copyWith(
//                       color: Theme.of(context).colorScheme.onSurface,
//                     ),
//               ),
//             const SizedBox(height: 24),

//             // Overview section
//             Text(
//               'Overview',
//               style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                     color: Theme.of(context).colorScheme.primary,
//                     fontWeight: FontWeight.bold,
//                   ),
//             ),
//             const SizedBox(height: 10),

//             for (final step in widget.meal.details)
//               Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 12,
//                   vertical: 8,
//                 ),
//                 child: Text(
//                   step,
//                   textAlign: TextAlign.center,
//                   style: Theme.of(context).textTheme.bodyMedium!.copyWith(
//                         color: Theme.of(context).colorScheme.onSurface,
//                       ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:meals/widgets/meal.dart';
import 'package:meals/widgets/video.dart';

class InfoScreen extends StatefulWidget {
  const InfoScreen({super.key, required this.meal});

  final Meal meal;

  @override
  _InfoScreenState createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen> {
  // late VideoPlayerController _controller;
  // bool _isInitialized = false;

  // @override
  // void initState() {
  //   super.initState();
  //   // Initialize the video player controller with the video URL
  //   _controller = VideoPlayerController.network(widget.meal.videoUrl)
  //     ..initialize().then((_) {
  //       setState(() {
  //         _isInitialized = true; // Video is ready to be played
  //       });
  //     }).catchError((error) {
  //       print("Error initializing video: $error"); // Error handling
  //     });
  // }

  // @override
  // void dispose() {
  //   _controller.dispose(); // Dispose of the video player controller
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 244, 183, 1),
      appBar: AppBar(
        title: Text(
          widget.meal.title,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        iconTheme: const IconThemeData(
          color: Color.fromARGB(
              255, 248, 197, 31), // Set the color of the drawer icon here
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Display the image
            Image.network(
              widget.meal.imageUrl,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),

            // // Display the video if it's initialized
            // if (_isInitialized)
            //   Column(
            //     children: [
            //       AspectRatio(
            //         aspectRatio: _controller.value.aspectRatio,
            //         child: VideoPlayer(_controller),
            //       ),
            //       IconButton(
            //         icon: Icon(
            //           _controller.value.isPlaying
            //               ? Icons.pause
            //               : Icons.play_arrow,
            //         ),
            //         onPressed: () {
            //           setState(() {
            //             _controller.value.isPlaying
            //                 ? _controller.pause()
            //                 : _controller.play();
            //           });
            //         },
            //       ),
            //     ],
            //   )
            // else
            //   const CircularProgressIndicator(), // Display a loading indicator while the video is initializing

            const SizedBox(height: 40),

            // Topic section
            Text(
              'Topic',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 10),

            // Theory section
            for (final ingredient in widget.meal.theory)
              Text(
                ingredient,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
              ),
            const SizedBox(height: 24),

            // Overview section
            Text(
              'Overview',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 10),

            for (final step in widget.meal.details)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Text(
                  step,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),
                ),
              ),
            // SamplePlayer(
            //   video: widget.meal.videoUrl,
            // )
            VideoDemo(
              video: widget.meal.videoUrl,
            )
          ],
        ),
      ),
    );
  }
}
