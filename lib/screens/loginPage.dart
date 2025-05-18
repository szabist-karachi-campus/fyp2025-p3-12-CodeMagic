// import 'dart:convert';
// import 'package:flutter/material.dart';

// import 'package:meals/screens/registration.dart';
// import 'package:meals/screens/tabs.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:velocity_x/velocity_x.dart';

// import 'package:http/http.dart' as http;
// import '../widgets/config.dart';
// import 'package:meals/providers/meals_provider.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class SignInPage extends ConsumerStatefulWidget {
//   const SignInPage({super.key});

//   @override
//   _SignInPageState createState() => _SignInPageState();
// }

// class _SignInPageState extends ConsumerState<SignInPage> {
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   final bool _isNotValidate = false;
//   late SharedPreferences prefs;

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     initSharedPref();
//   }

//   void initSharedPref() async {
//     prefs = await SharedPreferences.getInstance();
//   }

//   void loginUser() async {
//     if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
//       var reqBody = {
//         "email": emailController.text,
//         "password": passwordController.text
//       };

//       var response = await http.post(Uri.parse(login),
//           headers: {"Content-Type": "application/json"},
//           body: jsonEncode(reqBody));
//       final meals = ref.watch(mealsProvider);

//       var jsonResponse = jsonDecode(response.body);
//       if (jsonResponse['status']) {
//         var myToken = jsonResponse['token'];
//         prefs.setString('token', myToken);
//         Navigator.push(context,
//             MaterialPageRoute(builder: (context) => const TabsScreen()));
//       } else {
//         print('Something went wrong');
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Container(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height,
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//                 colors: [Color(0XFFF95A3B), Color(0XFFF96713)],
//                 begin: FractionalOffset.topLeft,
//                 end: FractionalOffset.bottomCenter,
//                 stops: [0.0, 0.8],
//                 tileMode: TileMode.mirror),
//           ),
//           child: Center(
//             child: SingleChildScrollView(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: <Widget>[
//                   const HeightBox(10),
//                   "Email Sign-In".text.size(22).yellow100.make(),
//                   TextField(
//                     controller: emailController,
//                     keyboardType: TextInputType.text,
//                     decoration: InputDecoration(
//                         filled: true,
//                         fillColor: Colors.white,
//                         hintText: "Email",
//                         errorText: _isNotValidate ? "Enter Proper Info" : null,
//                         border: const OutlineInputBorder(
//                             borderRadius:
//                                 BorderRadius.all(Radius.circular(10.0)))),
//                   ).p4().px24(),
//                   TextField(
//                     controller: passwordController,
//                     keyboardType: TextInputType.text,
//                     decoration: InputDecoration(
//                         filled: true,
//                         fillColor: Colors.white,
//                         hintText: "Password",
//                         errorText: _isNotValidate ? "Enter Proper Info" : null,
//                         border: const OutlineInputBorder(
//                             borderRadius:
//                                 BorderRadius.all(Radius.circular(10.0)))),
//                   ).p4().px24(),
//                   GestureDetector(
//                     onTap: () {
//                       loginUser();
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => const TabsScreen()));
//                     },
//                     child: HStack([
//                       VxBox(child: "LogIn".text.white.makeCentered().p16())
//                           .green600
//                           .roundedLg
//                           .make(),
//                     ]),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//         bottomNavigationBar: GestureDetector(
//           onTap: () {
//             Navigator.push(context,
//                 MaterialPageRoute(builder: (context) => const Registration()));
//           },
//           child: Container(
//               height: 25,
//               color: Colors.lightBlue,
//               child: Center(
//                   child: "Create a new Account..! Sign Up"
//                       .text
//                       .white
//                       .makeCentered())),
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meals/screens/forgotpassword.dart';

import 'package:meals/screens/registration.dart';
import 'package:meals/screens/tabs.dart';
import 'package:rive/rive.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import 'package:velocity_x/velocity_x.dart';

import 'package:http/http.dart' as http;
import '../widgets/config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignInPage extends ConsumerStatefulWidget {
  
  const SignInPage({super.key, required token});

  @override
  _SignInPageState createState() => _SignInPageState();
}

class _SignInPageState extends ConsumerState<SignInPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final bool _isNotValidate = false;
  late SharedPreferences prefs;
  var riveUrl = 'lib/assets/login1.riv';
  SMITrigger? failTrigger, successTrigger;
  SMIBool? isHandsUp, isChecking;
  SMINumber? lookNum;
  StateMachineController? stateMachineController;
  Artboard? artboard;
  

  @override
  void initState() {
    rootBundle.load(riveUrl).then((value) {
      final file = RiveFile.import(value);
      final art = file.mainArtboard;
      stateMachineController =
          StateMachineController.fromArtboard(art, "Login Machine");
      if (stateMachineController != null) {
        art.addController(stateMachineController!);
      }
      for (var element in stateMachineController!.inputs) {
        if (element.name == "isChecking") {
          isChecking = element as SMIBool;
        } else if (element.name == "isHandsUp") {
          isHandsUp = element as SMIBool;
        } else if (element.name == "trigSuccess") {
          failTrigger = element as SMITrigger;
        } else if (element.name == "numLook") {
          lookNum = element as SMINumber;
        }
      }

      setState(() => artboard = art);
      // Additional code for state updates here
    });
    super.initState();
    initSharedPref();
  }

  void initSharedPref() async {
    prefs = await SharedPreferences.getInstance();
  }

  void loginUser() async {
    if (emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
      var reqBody = {
        
        "email": emailController.text,
        "password": passwordController.text,
        
      };
      try {
        var response = await http.post(
          Uri.parse(login),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(reqBody),
        );
        if (response.statusCode == 200) {
          var jsonResponse = jsonDecode(response.body);
          if (jsonResponse['status']) {
            var myToken = jsonResponse['token'];
            prefs.setString('token', myToken);
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //       builder: (context) => TabsScreen(
            //             token: myToken,
            //           )),
            // );
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (context) => TabsScreen(
                        token: myToken,
                      )
                  //  builder: (context) => StreakScreen(
                  //       token: myToken,
                  //     )
                      ),





              (route) => false,
            );
          } else {
            showErrorDialog(
                'Server error: ${response.statusCode}. Please try again later.');
          }
        } else {
          showErrorDialog('Invalid credentials, try again!');

          var jsonResponse = jsonDecode(response.body);
          var myToken = jsonResponse['token'];
          prefs.setString('token', myToken);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Forgotpassword()),
          );
        }
      } catch (e) {
        showErrorDialog('An error occurred. Please try again.');
        //  Navigator.push(
        //                   context,
        //                   MaterialPageRoute(
        //                       builder: (context) => Forgotpassword(token: myToken,)),
        //                 );
      }
    } else {
      showErrorDialog('Please enter both email and password.');
      // var response = await http.post(
      //     Uri.parse(login),
      //     headers: {"Content-Type": "application/json"},
      //     body: jsonEncode(reqBody),
      //   );
      //  var jsonResponse = jsonDecode(response.body);
      //       var myToken = jsonResponse['token'];
      //       prefs.setString('token', myToken);
      //  Navigator.push(
      //                     context,
      //                     MaterialPageRoute(
      //                         builder: (context) => Forgotpassword(token: myToken,)),
      //                   );
    }
  }

  // void forgotPass() async {
  //   if (emailController.text.isNotEmpty) {
  //     var reqBody = {"email": emailController.text};
  //     try {
  //       var response = await http.post(
  //         Uri.parse(registration), // Ensure `forgotpassword` URL is defined
  //         headers: {"Content-Type": "application/json"},
  //         body: jsonEncode(reqBody),
  //       );
  //       if (response.statusCode == 200) {
  //         var jsonResponse = jsonDecode(response.body);
  //         if (jsonResponse['status']) {
  //           var myToken = jsonResponse['token'];
  //           prefs.setString('token', myToken);
  //           Navigator.push(
  //             context,
  //             MaterialPageRoute(
  //               builder: (context) => Forgotpassword(
  //                 token: myToken,
  //               ),
  //             ),
  //           );
  //         } else {
  //           showErrorDialog('Failed to retrieve token. Please try again.');
  //         }
  //       } else {
  //         showErrorDialog('Invalid email. Please try again.');
  //       }
  //     } catch (e) {
  //       showErrorDialog('An error occurred. Please try again.');
  //     }
  //   } else {
  //     showErrorDialog('Please enter your email.');
  //   }
  // }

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

  void lookAround() {
    isChecking?.change(true);
    isHandsUp?.change(false);
    lookNum?.change(0);
  }

  void moveEyes(value) {
    lookNum?.change(value.length.toDouble());
  }

  void handsUpOnEyes() {
    isHandsUp?.change(true);
    isChecking?.change(false);
  }

  void loginClick() {
    isChecking?.change(false);
    isHandsUp?.change(false);
    if (emailController.text == 'email' &&
        passwordController.text == 'password') {
      successTrigger?.fire();
    } else {
      failTrigger?.fire();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  if (artboard != null)
                    const SizedBox(
                      height: 300,
                      width: 500,
                      // child: Rive(artboard: artboard!),
                    ),
                  const SizedBox(
                    height: 30,
                  ),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 31.0), // Adjust the value as needed

                      child: Text(
                        "Login",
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
                    height: 30,
                  ),
                  SizedBox(
                    width: 300,
                    child: TextField(
                      onChanged: ((value) => moveEyes(value)),
                      onTap: lookAround,
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Email",
                        errorText: _isNotValidate ? "Enter valid email" : null,
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10.0)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  SizedBox(
                    width: 300,
                    child: TextField(
                      onChanged: ((value) => ()),
                      onTap: handsUpOnEyes,
                      controller: passwordController,
                      obscureText: true,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Password",
                        errorText:
                            _isNotValidate ? "Enter valid password" : null,
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10.0)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  GestureDetector(
                    onTap: () {
                      loginClick();
                      loginUser();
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
                        "Login",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // Text color
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Forgotpassword()),
                        );
                      },
                      child: const Text("Forgot Password?"))
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Registration()),
            );
          },
          child: Container(
            height: 25,
            color: Colors.black,
            child: const Center(
               child: Text.rich(
      TextSpan(
        text: "Create a new Account Now! ",
        style: TextStyle(color: Colors.white,fontSize:16),
        children: [
          TextSpan(
            text: "SignUp",
            style: TextStyle(color: Color.fromARGB(255, 237, 250, 51)),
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
}
