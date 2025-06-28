// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:jwt_decoder/jwt_decoder.dart';
// import 'package:meals/widgets/config.dart';
// import 'package:dashed_circular_progress_bar/dashed_circular_progress_bar.dart';

// //final ValueNotifier<double> _valueNotifier = ValueNotifier(0);

// class StreakScreen extends StatefulWidget {
//   final String token; // If your API needs a user token

//   const StreakScreen({super.key, required this.token});

//   @override
//   State<StreakScreen> createState() => _StreakScreenState();
// }

// class _StreakScreenState extends State<StreakScreen> {
//    late int streak;
//   late int bestStreak ;
//  late   String password;
//   late String userId;
//   late String name;
//   double progress = 0.0;

//  late  String email;
// //final String showStreakUrl = 'https://yourapi.com/showStreak'; // Change this

//   @override
//   void initState() {
//     super.initState();
    
//      Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
//      userId =jwtDecodedToken['_id'] ??'no id found';
//     // password = jwtDecodedToken['password'] ??'no pass found';
//     streak = jwtDecodedToken['streak'] ??99 ;
//      name = jwtDecodedToken['name'] ??'no name';
//     bestStreak = jwtDecodedToken['bestStreak'] ??7 ;
//     email =
//         jwtDecodedToken['email'] ?? 'User'; // Default to 'User' if name is null
   
//    fetchStreak(userId);
//    //fetchName(name);
//   }
// Future<void> fetchStreak(userId) async { 
//     try {
//         var regBody = {
//        "_id":userId,
//       // "password":password
//        //"streak":streak,
     
//       };
//       var response = await http.post(
//         Uri.parse(showUpdateStreak),
//         headers: {
//           "Content-Type": "application/json",
         
//         },
//           body: jsonEncode(regBody)
      
//       );

//       if (response.statusCode == 200) {
//         var jsonResponse = jsonDecode(response.body);
//         setState(() {
//           streak = jsonResponse['streak']??7;
//           progress = (streak / bestStreak).clamp(0.0, 1.0);

//           bestStreak = jsonResponse['bestStreak']??7;
//         });
//       } else {
//         throw Exception("Failed to load Streak Information");
//       }
//     } catch (e) {
//       debugPrint("Error fetching streak: $e");
//     }
//   }



 



//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Your Streaks"),
//       ),
//       body: Center(
//         child: Card(
//           margin: const EdgeInsets.all(16),
//           elevation: 4,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//           child: Padding(
//             padding: const EdgeInsets.all(20),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 const Text("🔥 Daily Streak", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 20),
//                 Text("$streak streak", style: const TextStyle(fontSize: 28, color: Colors.orangeAccent)),
//                 const SizedBox(height: 20),
//                 Text("$userId email", style: const TextStyle(fontSize: 28, color: Colors.orangeAccent)),
//                   const SizedBox(height: 20),
//                 Text("$name name", style: const TextStyle(fontSize: 28, color: Colors.orangeAccent)),
//                   const SizedBox(height: 20),
//                 Text("$bestStreak bestStreak", style: const TextStyle(fontSize: 28, color: Colors.orangeAccent)),
// //                 ElevatedButton(
// //   onPressed: () => fetchStreak(userId),
// //   child: Text("Refresh Streak"),
// // ),

//                // fetchStreak(userId),
//                 // const SizedBox(height: 20),
//                 // const Text("🏆 Best Streak", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//                 // const SizedBox(height: 10),
//                 // Text("$bestStreak Days", style: const TextStyle(fontSize: 28, color: Colors.green)),

// ElevatedButton(
//   onPressed: () => fetchStreak(userId),
//   child: const Text("Refresh Streak"),
// ),

//                   Text(
//           '🔥 Streak: $streak / 10',
          
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         SizedBox(height: 8),
//         Container(
//           height: 20,
//           decoration: BoxDecoration(
//             color: Colors.grey.shade300,
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Stack(
//             children: [
//               FractionallySizedBox(
//                 widthFactor: progress,
//                 child: Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [Colors.orange, Colors.deepOrange],
//                     ),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                 ),
//               ),
// //               DashedCircularProgressBar.aspectRatio(
// //   aspectRatio: 1, // width ÷ height
// //   valueNotifier: _valueNotifier,
// //   progress: 478,
// //   maxProgress: 670,
// //   corners: StrokeCap.butt,
// //   foregroundColor: Colors.blue,
// //   backgroundColor: const Color(0xffeeeeee),
// //   foregroundStrokeWidth: 36,
// //   backgroundStrokeWidth: 36,
// //   animation: true,
// //   child: Center(
// //     child: ValueListenableBuilder(
// //       valueListenable: _valueNotifier,
// //       builder: (_, double value, __) => Text(
// //         '${value.toInt()}%',
// //         style: const TextStyle(
// //           color: Colors.black,
// //           fontWeight: FontWeight.w300,
// //           fontSize: 60
// //         ),
// //       ),
// //     ),
// //   ),
// // )
//               ],
//             ),
//           ),
//    ] ),
//         ),
//       ),
//     ),);
//   }
// }




// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:jwt_decoder/jwt_decoder.dart';
// import 'package:meals/widgets/config.dart';
// import 'package:dashed_circular_progress_bar/dashed_circular_progress_bar.dart';

// class StreakScreen extends StatefulWidget {
//   final String token;

//   const StreakScreen({super.key, required this.token});

//   @override
//   State<StreakScreen> createState() => _StreakScreenState();
// }

// class _StreakScreenState extends State<StreakScreen> {
//   late int streak;
//   late int bestStreak;
//   late String userId;
//   late String name;
//   late String email;
//   bool isLoading = false;

//   final ValueNotifier<double> _valueNotifier = ValueNotifier(0);

//   @override
//   void initState() {
//     super.initState();
//     Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
//     userId = jwtDecodedToken['_id'] ?? 'no id';
//     streak = jwtDecodedToken['streak'] ?? 0;
//     name = jwtDecodedToken['name'] ?? 'Unknown';
//     bestStreak = jwtDecodedToken['bestStreak'] ?? 10;
//     email = jwtDecodedToken['email'] ?? 'Not Provided';

//     _valueNotifier.value = streak.toDouble();
//     fetchStreak();
//   }

//   Future<void> fetchStreak() async {
//     try {
//       setState(() => isLoading = true);
//       var response = await http.post(
//         Uri.parse(showUpdateStreak),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"_id": userId}),
//       );

//       if (response.statusCode == 200) {
//         var jsonResponse = jsonDecode(response.body);
//         setState(() {
//           streak = jsonResponse['streak'] ?? 0;
//           bestStreak = jsonResponse['bestStreak'] ?? 10;
//           _valueNotifier.value = streak.toDouble();
//         });
//       } else {
//         throw Exception("Server error: ${response.statusCode}");
//       }
//     } catch (e) {
//       debugPrint("Error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to fetch streak!')),
//       );
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   void dispose() {
//     _valueNotifier.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.deepPurple[50],
//       // appBar: AppBar(
//       //   title: const Text("🔥 Your Streaks"),
//       //   backgroundColor: Colors.deepPurple,
//       //   centerTitle: true,
//       // ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Center(
//             child: Card(
//               elevation: 8,
//               color: Colors.white,
//               shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Text(
//                       "🔥 Daily Streak",
//                       style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 2, 49, 129)),
//                     ),
//                     const SizedBox(height: 30),

//                     DashedCircularProgressBar.aspectRatio(
//                       aspectRatio: 1,
//                       valueNotifier: _valueNotifier,
//                       progress: streak.toDouble(),
//                       // maxProgress: bestStreak.toDouble(),
//                        maxProgress: 10,
//                       corners: StrokeCap.round,
//                       foregroundColor: Colors.deepPurple,
//                       backgroundColor: Colors.grey.shade300,
//                       foregroundStrokeWidth: 20,
//                       backgroundStrokeWidth: 20,
//                       animation: true,
//                       child: Center(
//                         child: ValueListenableBuilder(
//                           valueListenable: _valueNotifier,
//                           builder: (_, double value, __) => Text(
//                             '${value.toInt()}🔥',
//                             style: const TextStyle(
//                               color: Colors.deepPurple,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 36,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 30),
//                     _infoRow("👑 Best Streak", "$bestStreak Days"),
//                     const SizedBox(height: 10),
//                     // _infoRow("🧑 Name", name),
//                     // const SizedBox(height: 10),
//                     // _infoRow("📧 Email", email),

//                     const SizedBox(height: 30),
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton.icon(
//                         onPressed: isLoading ? null : fetchStreak,
//                         icon: isLoading
//                             ? const SizedBox(
//                                 height: 16,
//                                 width: 16,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 2,
//                                   color: Color.fromARGB(255, 255, 255, 255),
//                                 ),
//                               )
//                             : const Icon(Icons.refresh),
//                         label: const Text("Refresh Streak",style: TextStyle(color: Colors.white),),
//                         style: ElevatedButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                           backgroundColor: const Color.fromARGB(255, 2, 49, 129),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _infoRow(String label, String value) {
//     return Row(
//       children: [
//         Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
//         const Spacer(),
//         Text(value, style: const TextStyle(fontSize: 16, color: Colors.black87)),
//       ],
//     );
//   }
// }






import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:meals/widgets/config.dart';
import 'package:dashed_circular_progress_bar/dashed_circular_progress_bar.dart';

class StreakScreen extends StatefulWidget {
  final String token;

  const StreakScreen({super.key, required this.token});

  @override
  State<StreakScreen> createState() => _StreakScreenState();
}

class _StreakScreenState extends State<StreakScreen> {
  late int streak;
  late int bestStreak;
  late String userId;
  late String name;
  late String email;
  bool isLoading = false;

  final ValueNotifier<double> _valueNotifier = ValueNotifier(0);
  late Timer _streakTimer;

  @override
  void initState() {
    super.initState();

    // Decode JWT Token
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
    userId = jwtDecodedToken['_id'] ?? 'no id';
    streak = jwtDecodedToken['streak'] ?? 0;
    name = jwtDecodedToken['name'] ?? 'Unknown';
    bestStreak = jwtDecodedToken['bestStreak'] ?? 10;
    email = jwtDecodedToken['email'] ?? 'Not Provided';

    _valueNotifier.value = streak.toDouble();
    fetchStreak();

    // Auto refresh streak every 1 minute
    _streakTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      fetchStreak();
    });
  }

  Future<void> fetchStreak() async {
    try {
      setState(() => isLoading = true);
      var response = await http.post(
        Uri.parse(showUpdateStreak),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"_id": userId}),
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        setState(() {
          streak = jsonResponse['streak'] ?? 0;
          bestStreak = jsonResponse['bestStreak'] ?? 10;
          _valueNotifier.value = streak.toDouble();
        });
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to fetch streak!')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    _valueNotifier.dispose();
    _streakTimer.cancel(); // cancel timer to avoid memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Card(
              elevation: 8,
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      "🔥 Daily Streak",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 2, 49, 129),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Circular progress
                    DashedCircularProgressBar.aspectRatio(
                      aspectRatio: 1,
                      valueNotifier: _valueNotifier,
                      progress: streak.toDouble(),
                      maxProgress: 10,
                      corners: StrokeCap.round,
                      foregroundColor: Colors.deepPurple,
                      backgroundColor: Colors.grey.shade300,
                      foregroundStrokeWidth: 20,
                      backgroundStrokeWidth: 20,
                      animation: true,
                      child: Center(
                        child: ValueListenableBuilder(
                          valueListenable: _valueNotifier,
                          builder: (_, double value, __) => Text(
                            '${value.toInt()}🔥',
                            style: const TextStyle(
                              color: Colors.deepPurple,
                              fontWeight: FontWeight.bold,
                              fontSize: 36,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                    _infoRow("👑 Best Streak", "$bestStreak Days"),
                    const SizedBox(height: 30),

                    // Refresh Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: isLoading ? null : fetchStreak,
                        icon: isLoading
                            ? const SizedBox(
                                height: 16,
                                width: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.refresh),
                        label: const Text(
                          "Refresh Streak",
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: const Color.fromARGB(255, 2, 49, 129),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        const Spacer(),
        Text(value, style: const TextStyle(fontSize: 16, color: Colors.black87)),
      ],
    );
  }
}
