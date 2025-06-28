// import 'package:flutter/material.dart';
// import 'package:rive/rive.dart';

// class LeaderBoardScreen extends StatelessWidget {
//   const LeaderBoardScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.white,
//       child: Column(
//         children: [
//           const SizedBox(
//             height: 300,
//             child: RiveAnimation.asset('lib/assets/progress.riv'),
//           ),
//           const SizedBox(
//             height: 40,
//           ),
//           Align(
//             alignment: Alignment.center,
//             child: Text(
//               'Development in Progress!!',
//               textAlign: TextAlign.center,
//               style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                     color: Theme.of(context).colorScheme.secondary,
//                     fontWeight: FontWeight.bold,
//                   ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:meals/widgets/config.dart';
// Model class for a user entry
class UserScore {
  final String name;
  final int finalScore;

  UserScore({required this.name, required this.finalScore});

  factory UserScore.fromJson(Map<String, dynamic> json) {
    return UserScore(
      name: json['name'],
      finalScore: json['finalScore'],
    );
  }
}


class LeaderboardScreen extends StatelessWidget {
   LeaderboardScreen({Key? key, required String token}) : super(key: key);

  
  Future<List<UserScore>> fetchLeaderboard() async {
    final response = await http.get(Uri.parse(amaal));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => UserScore.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load leaderboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
        backgroundColor: Colors.blueAccent,
      ),
      body: FutureBuilder<List<UserScore>>(
        future: fetchLeaderboard(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No data available'));
          }

          final users = snapshot.data!;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blueAccent,
                  child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
                ),
                title: Text(user.name),
                trailing: Text('Score: ${user.finalScore}'),
              );
            },
          );
        },
      ),
    );
  }
}
