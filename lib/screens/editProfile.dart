import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import 'package:velocity_x/velocity_x.dart';

import 'package:http/http.dart' as http;
import '../widgets/config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Editprofile extends ConsumerStatefulWidget {
  
  
  const Editprofile({super.key});

  @override
  _EditprofileState createState() => _EditprofileState();
}

class _EditprofileState extends ConsumerState<Editprofile> {
  TextEditingController newnameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  
  //final bool _isNotValidate = false;
  late SharedPreferences prefs;

  @override
  void initState() {
    super.initState();
    //  Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
    //  _id = jwtDecodedToken['_id'];
   // initSharedPref();
  }

  // void initSharedPref() async {
  //   prefs = await SharedPreferences.getInstance();
  //  // String? userId = prefs.getString('_id');
  // }

 void changePass() async {
   // final prefs = await SharedPreferences.getInstance();
 // String? userId = prefs.getString('_id');

 

  if (newnameController.text.isNotEmpty) {
    

    var reqBody = {
      "email":emailController.text,
      "newName": newnameController.text
    };

    try {
      var response = await http.post(
        Uri.parse(changeUsername),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(reqBody),
      );

      var jsonResponse = jsonDecode(response.body);
      if (response.statusCode == 200 ) {
        showErrorDialog1('Username Updated!!!');
      } else {
        String serverMessage = jsonResponse['message'] ?? 'Update failed.';
        showErrorDialog(serverMessage);
      }
    } catch (e) {
      showErrorDialog('An error occurred. Please try again.');
    }
  } else {
    showErrorDialog('Please enter a name.');
  }
}

  void showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void showErrorDialog1(String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Success!'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          color: Colors.white,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const SizedBox(
                    height: 200, // Adjust height as needed
                    child: RiveAnimation.asset('lib/assets/new_file.riv'),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 31.0), // Adjust the value as needed

                      child: Text(
                        "Change Username",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,

                          color: Color.fromARGB(255, 2, 49,
                              129), // Use a predefined dark blue color
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  SizedBox(
                    width: 300,
                    child: TextField(
                      controller: newnameController,
                      obscureText: false,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Enter new UserName",
                       
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10.0)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                    SizedBox(
                    width: 300,
                    child: TextField(
                      controller: emailController,
                      obscureText: false,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Enter Email",
                       
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10.0)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      changePass();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 60),
                      decoration: BoxDecoration(
                        color:
                            const Color.fromARGB(255, 2, 49, 129), // Base color
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          // Light shadow
                          const BoxShadow(
                            color: Colors.white,
                            offset: Offset(-4, -4),
                            blurRadius: 6,
                          ),
                          // Dark shadow
                          BoxShadow(
                            color: Colors.grey.shade600,
                            offset: const Offset(4, 4),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: const Text(
                        "Update UserName",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // Text color
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // bottomNavigationBar: GestureDetector(
        //   onTap: () {
        //     Navigator.push(
        //       context,
        //       MaterialPageRoute(builder: (context) => const Registration()),
        //     );
        //   },
        //   child: Container(
        //     height: 25,
        //     color: Colors.black,
        //     child: const Center(
        //       child: Text(
        //         "Go Back to........ Sign Up Form",
        //         style: TextStyle(color: Colors.white),
        //       ),
        //     ),
        //   ),
        // ),
      ),
    );
  }
}
