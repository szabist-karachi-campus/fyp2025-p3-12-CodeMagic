// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:jwt_decoder/jwt_decoder.dart';
// import 'package:meals/screens/editProfile.dart';
// import 'package:meals/screens/loginPage.dart';
// import 'package:meals/widgets/config.dart';
// import 'package:http/http.dart' as http;
// import 'package:rive/rive.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class Profile extends StatefulWidget {
//   final String token;

//   const Profile({required this.token, super.key});

//   @override
//   State<Profile> createState() => _ProfileState();
// }

// class _ProfileState extends State<Profile> {
//   late String email;
//   late String name;
//   late List<dynamic> tasks;
//  // late String _id;
//   late SharedPreferences prefs;
//  // late final String myToken;
//  //var myToken ='fffff';
//  late String userId;

//   @override
//   void initState() {
//     super.initState();
//     Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
//     email = jwtDecodedToken['email'];
//     userId = jwtDecodedToken['_id'];
//     name =
//         jwtDecodedToken['name'] ?? 'User'; // Default to 'User' if name is null
//     tasks = [];
//     getTodoList(userId);
//     fetchStreak(userId);
//   }
  
//   void initSharedPref() async {
//     prefs = await SharedPreferences.getInstance();
//   }

//   void getTodoList(String userId) async {
//     try {
//       var regBody = {
//         "_id": userId,
        
//       };
//       var response = await http.post(
//         Uri.parse(getUserData1),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode(regBody),
//       );

//       if (response.statusCode == 200) {
//         var jsonResponse = jsonDecode(response.body);
//         setState(() {
//           // Update the name if available in the response
//           name = jsonResponse['name'] ?? name;
//           tasks = jsonResponse['success'] ?? [];
//            var myToken = jsonResponse['token'];
//             prefs.setString('token', myToken);
         

//         });
//       } else {
        
//         throw Exception("Failed to load tasks");
//       }
//     } catch (e) {
//       debugPrint("Error: $e");
//     }
//   }




//   Future<void> fetchStreak(userId) async { 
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
//           var myToken = jsonResponse['token'];
//             //prefs.setString('token', myToken);
//          Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => Editprofile(
             
//             ),
//           ),
//         );
//       } else {
//         throw Exception("Failed to load Streak Information");
//       }
//     } catch (e) {
//       debugPrint("Error fetching streak: $e");
//     }
//   }


//   // Future<void> editProfile() async{
    
//   // }

//   Future<void> deleteItem() async {
//     try {
//       var regBody = {"_id": userId};

//       var response = await http.post(
//         Uri.parse(deleteUserData),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode(regBody),
//       );

//       var jsonResponse = jsonDecode(response.body);
//       if (jsonResponse['status']) {
//         debugPrint('Profile deleted successfully');
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (context) => SignInPage(
//               token: () {},
//             ),
//           ),
//         );
//       } else {
//         debugPrint('Failed to delete profile');
//       }
//     } catch (e) {
//       debugPrint('Error deleting profile: $e');
//     }
//   }
  
// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//     backgroundColor: Colors.white,
//     appBar: AppBar(
//       title: const Text(
//         'Profile',
//         style: TextStyle(color: Colors.white),
//       ),
//       backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
//       leading: IconButton(
//         icon: const Icon(Icons.arrow_back),
//         color: Colors.white,
//         onPressed: () => Navigator.pop(context),
//       ),
//       actions: [
//    IconButton(
//   icon: const Icon(Icons.refresh, color: Colors.white),
//   tooltip: "Refresh",
//   onPressed: () async {
//     print(email);
//     print(name);
//      getTodoList(userId);
//   },
// ),

//   ],
//     ),
//     body: SingleChildScrollView( // <-- Prevents overflow
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(30.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const CircleAvatar(
//                   backgroundColor: Colors.black,
//                   radius: 40.0,
//                   child: Icon(
//                     Icons.email,
//                     size: 50.0,
//                     color: Colors.lightBlueAccent,
//                   ),
//                 ),
//                 const SizedBox(height: 20.0),
//              Container(
//   padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
//   margin: const EdgeInsets.only(top: 10.0, bottom: 10.0),
//   decoration: BoxDecoration(
//     color: const Color(0xFFF5F7FA),
//     borderRadius: BorderRadius.circular(12.0),
//     boxShadow: [
//       BoxShadow(
//         color: Colors.grey.withOpacity(0.2),
//         blurRadius: 10,
//         offset: const Offset(0, 4),
//       ),
//     ],
//   ),
//   child: Row(
//     children: [
//       const Icon(Icons.person, color: Color.fromARGB(255, 2, 49, 129), size: 28),
//       const SizedBox(width: 15),
//       Expanded(
//         child: Text(
//           name,
//           style: const TextStyle(
//             fontSize: 18.0,
//             fontWeight: FontWeight.w500,
//             color: Colors.black87,
//           ),
//         ),
//       ),
//     ],
//   ),
// ),
// Container(
//   padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
//   margin: const EdgeInsets.only(bottom: 10.0),
//   decoration: BoxDecoration(
//     color: const Color(0xFFF5F7FA),
//     borderRadius: BorderRadius.circular(12.0),
//     boxShadow: [
//       BoxShadow(
//         color: Colors.grey.withOpacity(0.2),
//         blurRadius: 10,
//         offset: const Offset(0, 4),
//       ),
//     ],
//   ),
//   child: Row(
//     children: [
//       const Icon(Icons.email, color: Color.fromARGB(255, 2, 49, 129), size: 28),
//       const SizedBox(width: 15),
//       Expanded(
//         child: Text(
//           email,
//           style: const TextStyle(
//             fontSize: 18.0,
//             fontWeight: FontWeight.w500,
//             color: Colors.black87,
//           ),
//         ),
//       ),
//     ],
//   ),
// ),


//                 // Delete Profile Button
//                 TextButton(
//                   onPressed: () async {
//                     final shouldDelete = await showDialog<bool>(
//                       context: context,
//                       builder: (context) => AlertDialog(
//                         title: const Text(
//                           'Confirm Deletion',
//                           style: TextStyle(
//                             color: Color.fromARGB(255, 2, 49, 129),
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         content: const Text('Are you sure you want to delete your profile?'),
//                         actions: [
//                           TextButton(
//                             onPressed: () => Navigator.pop(context, false),
//                             child: const Text('Cancel', style: TextStyle(color: Color.fromARGB(255, 2, 49, 129))),
//                           ),
//                           TextButton(
//                             onPressed: () => Navigator.pop(context, true),
//                             child: const Text('Delete', style: TextStyle(color: Color.fromARGB(255, 2, 49, 129))),
//                           ),
//                         ],
//                       ),
//                     );

//                     if (shouldDelete == true) {
//                       await deleteItem();
//                     }
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
//                     width: 250,
//                     decoration: BoxDecoration(
//                       color: const Color.fromARGB(255, 2, 49, 129),
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         const BoxShadow(
//                           color: Colors.white,
//                           offset: Offset(-4, -4),
//                           blurRadius: 6,
//                         ),
//                         BoxShadow(
//                           color: Colors.grey.shade600,
//                           offset: const Offset(4, 4),
//                           blurRadius: 6,
//                         ),
//                       ],
//                     ),
//                     child: const Text(
//                       "Delete Profile",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 15),

//                 // Edit Profile Button (same style)
//                 TextButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => const Editprofile()),
//                     );
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 60),
//                     width: 250,
//                     decoration: BoxDecoration(
//                       color: const Color.fromARGB(255, 2, 49, 129),
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         const BoxShadow(
//                           color: Colors.white,
//                           offset: Offset(-4, -4),
//                           blurRadius: 6,
//                         ),
//                         BoxShadow(
//                           color: Colors.grey.shade600,
//                           offset: const Offset(4, 4),
//                           blurRadius: 6,
//                         ),
//                       ],
//                     ),
//                     child: const Text(
//                       "Edit Profile",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 30),

//                 const SizedBox(
//                   height: 300,
//                   width: 600,
//                   child: RiveAnimation.asset('lib/assets/rocket_demo.riv'),
//                 ),
//               ],
//             ),
//           ),
//           ElevatedButton(
//   onPressed: () => getTodoList(userId),
//   child: const Text("Refresh data"),
// ),
//         ],
//       ),
//     ),
//   );
// }


// }





import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:meals/screens/editProfile.dart';
import 'package:meals/screens/loginPage.dart';
import 'package:meals/widgets/config.dart';
import 'package:http/http.dart' as http;
import 'package:rive/rive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profile extends StatefulWidget {
  final String token;

  const Profile({required this.token, super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  late String email;
  late String name;
  late List<dynamic> tasks;
  late String userId;
  late SharedPreferences prefs;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    initSharedPref();
    decodeToken();
    getTodoList();
  }

  void initSharedPref() async {
    prefs = await SharedPreferences.getInstance();
  }

  void decodeToken() {
    Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
    email = jwtDecodedToken['email'];
    userId = jwtDecodedToken['_id'];
    name = jwtDecodedToken['name'] ?? 'User';
    tasks = [];
  }

  Future<void> getTodoList() async {
    setState(() {
      isLoading = true;
    });

    try {
      var regBody = {
        "_id": userId,
      };

      var response = await http.post(
        Uri.parse(getUserData1),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${widget.token}" // Add token to headers
        },
        body: jsonEncode(regBody),
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        setState(() {
          name = jsonResponse['name'] ?? name;
          tasks = jsonResponse['success'] ?? [];
          if (jsonResponse.containsKey('token')) {
            prefs.setString('token', jsonResponse['token']);
          }
        });
      } else {
        throw Exception("Failed to load tasks: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error fetching data: ${e.toString()}")),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> fetchStreak() async {
    try {
      var regBody = {
        "_id": userId,
      };

      var response = await http.post(
        Uri.parse(showUpdateStreak),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${widget.token}"
        },
        body: jsonEncode(regBody),
      );

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        if (jsonResponse.containsKey('token')) {
          prefs.setString('token', jsonResponse['token']);
        }
      } else {
        throw Exception("Failed to load Streak Information");
      }
    } catch (e) {
      debugPrint("Error fetching streak: $e");
    }
  }

  Future<void> deleteItem() async {
    try {
      var regBody = {"_id": userId};

      var response = await http.post(
        Uri.parse(deleteUserData),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${widget.token}"
        },
        body: jsonEncode(regBody),
      );

      var jsonResponse = jsonDecode(response.body);
      if (jsonResponse['status']) {
        debugPrint('Profile deleted successfully');
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => SignInPage(token: () {}),
          ),
        );
      } else {
        debugPrint('Failed to delete profile');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to delete profile')),
        );
      }
    } catch (e) {
      debugPrint('Error deleting profile: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error deleting profile: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: "Refresh",
            onPressed: isLoading ? null : getTodoList,
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(30.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CircleAvatar(
                          backgroundColor: Colors.black,
                          radius: 40.0,
                          child: Icon(
                            Icons.email,
                            size: 50.0,
                            color: Colors.lightBlueAccent,
                          ),
                        ),
                        const SizedBox(height: 20.0),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 15.0, horizontal: 20.0),
                          margin: const EdgeInsets.only(top: 10.0, bottom: 10.0),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F7FA),
                            borderRadius: BorderRadius.circular(12.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.person,
                                  color: Color.fromARGB(255, 2, 49, 129),
                                  size: 28),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Text(
                                  name,
                                  style: const TextStyle(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 15.0, horizontal: 20.0),
                          margin: const EdgeInsets.only(bottom: 10.0),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F7FA),
                            borderRadius: BorderRadius.circular(12.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.email,
                                  color: Color.fromARGB(255, 2, 49, 129),
                                  size: 28),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Text(
                                  email,
                                  style: const TextStyle(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () async {
                            final shouldDelete = await showDialog<bool>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text(
                                  'Confirm Deletion',
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 2, 49, 129),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                content: const Text(
                                    'Are you sure you want to delete your profile?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context, false),
                                    child: const Text('Cancel',
                                        style: TextStyle(
                                            color: Color.fromARGB(
                                                255, 2, 49, 129))),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pop(context, true),
                                    child: const Text('Delete',
                                        style: TextStyle(
                                            color: Color.fromARGB(
                                                255, 2, 49, 129))),
                                  ),
                                ],
                              ),
                            );

                            if (shouldDelete == true) {
                              await deleteItem();
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 60),
                            width: 250,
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
                              "Delete Profile",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => Editprofile()),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 60),
                            width: 250,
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
                              "Edit Profile",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        const SizedBox(
                          height: 300,
                          width: 600,
                          child: RiveAnimation.asset('lib/assets/rocket_demo.riv'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
