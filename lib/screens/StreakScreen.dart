import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:meals/widgets/config.dart';

class StreakScreen extends StatefulWidget {
  final String token; // If your API needs a user token

  const StreakScreen({super.key, required this.token});

  @override
  State<StreakScreen> createState() => _StreakScreenState();
}

class _StreakScreenState extends State<StreakScreen> {
   late int streak;
  late int bestStreak ;
 late   String password;
  late String userId;
  late String name;
  double progress = 0.0;

 late  String email;
//final String showStreakUrl = 'https://yourapi.com/showStreak'; // Change this

  @override
  void initState() {
    super.initState();
    
     Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
     userId =jwtDecodedToken['_id'] ??'no id found';
    // password = jwtDecodedToken['password'] ??'no pass found';
    streak = jwtDecodedToken['streak'] ??99 ;
     name = jwtDecodedToken['name'] ??'no name';
    bestStreak = jwtDecodedToken['bestStreak'] ??7 ;
    email =
        jwtDecodedToken['email'] ?? 'User'; // Default to 'User' if name is null
   
   fetchStreak(userId);
   //fetchName(name);
  }
Future<void> fetchStreak(userId) async { 
    try {
        var regBody = {
       "_id":userId,
      // "password":password
       //"streak":streak,
     
      };
      var response = await http.post(
        Uri.parse(showUpdateStreak),
        headers: {
          "Content-Type": "application/json",
         
        },
          body: jsonEncode(regBody)
      
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        setState(() {
          streak = jsonResponse['streak']??7;
          progress = (streak / bestStreak).clamp(0.0, 1.0);

          bestStreak = jsonResponse['bestStreak']??7;
        });
      } else {
        throw Exception("Failed to load Streak Information");
      }
    } catch (e) {
      debugPrint("Error fetching streak: $e");
    }
  }



 



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Streaks"),
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("🔥 Daily Streak", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                Text("$streak streak", style: const TextStyle(fontSize: 28, color: Colors.orangeAccent)),
                const SizedBox(height: 20),
                Text("$userId email", style: const TextStyle(fontSize: 28, color: Colors.orangeAccent)),
                  const SizedBox(height: 20),
                Text("$name name", style: const TextStyle(fontSize: 28, color: Colors.orangeAccent)),
                  const SizedBox(height: 20),
                Text("$bestStreak bestStreak", style: const TextStyle(fontSize: 28, color: Colors.orangeAccent)),
//                 ElevatedButton(
//   onPressed: () => fetchStreak(userId),
//   child: Text("Refresh Streak"),
// ),

               // fetchStreak(userId),
                // const SizedBox(height: 20),
                // const Text("🏆 Best Streak", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                // const SizedBox(height: 10),
                // Text("$bestStreak Days", style: const TextStyle(fontSize: 28, color: Colors.green)),

ElevatedButton(
  onPressed: () => fetchStreak(userId),
  child: const Text("Refresh Streak"),
),

                  Text(
          '🔥 Streak: $streak / $bestStreak',
          
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Container(
          height: 20,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            children: [
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.orange, Colors.deepOrange],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              ],
            ),
          ),
   ] ),
        ),
      ),
    ),);
  }
}
