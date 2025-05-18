import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:meals/widgets/otp_login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'loginPage.dart';
import 'package:http/http.dart' as http;
import '../widgets/config.dart';

class Registration extends StatefulWidget {
  const Registration({super.key});

  @override
  _RegistrationState createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {
  // Controllers for text fields
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController securityController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  // SharedPreferences and form validation
  late SharedPreferences prefs;
  final _formKey = GlobalKey<FormState>();
  bool _isNotValidate = false;
  String otpCode = '';
  String? otpHash;

  @override
  void initState() {
    super.initState();
    _initializePrefs();
  }

  Future<void> _initializePrefs() async {
    prefs = await SharedPreferences.getInstance();
  }

  // Validation functions for fields
  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
      return 'Name should only contain letters';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password should be at least 8 characters';
    }
    return null;
  }

  String? validateSecurity(String? value) {
    if (value == null || value.isEmpty) {
      return 'Security question answer is required';
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
      return 'Answer should only contain letters';
    }
    return null;
  }

  String? validateotp(String? value) {
    if (value == null || value.isEmpty) {
      return 'OTP is required';
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
      return 'Please enter valid OTP';
    }
    return null;
  }

  Future<void> sendOTP() async {
    final response = await http.post(
      Uri.parse("http://192.168.18.160:3000/otp-login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": emailController.text}),
    );

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      //if(mounted){}
setState(() {
        otpHash = jsonResponse["hash"];
      });
      
      

      if (response.statusCode == 200) {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => OTPVerifyPage(
        //       email: emailController.text,
        //       otpHash: response.body,
        //     ),
        //   ),
        // );
      }

      print("OTP Sent Successfully!");
    } else {
      print("Failed to send OTP");
    }
  }

  // Future<void> verifyOTP() async {
  //   if (otpController.text.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Please enter OTP')),
  //     );
  //     return;
  //   }

  //   try {
  //     final response = await http.post(
  //       Uri.parse("http://192.168.18.160:3000/otp-verify"),
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode({
  //         "email": emailController.text, // Send email along with OTP
  //         "otp": otpController.text,
  //         "hash": otpHash,
  //       }),
  //     );

  //     if (response.statusCode == 200) {
  //       var jsonResponse = jsonDecode(response.body);
  //       if (jsonResponse['status'] == true) {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           const SnackBar(content: Text('OTP Verified Successfully!')),
  //         );

  //         // Proceed with registration after OTP verification
  //       } else {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(content: Text(jsonResponse['message'] ?? 'Invalid OTP')),
  //         );
  //       }
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text('Failed to verify OTP')),
  //       );
  //     }
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text('Error: $e')),
  //     );
  //   }
  // }

  // Future<void> verifyOTP(String email, String otpHash, String otpCode) async {
  //   var url = Uri.http("127.0.0.1:4500", "/api/otp-login");

  //   // Send a POST request to the server
  //   var response = await http.post(
  //     url,
  //     headers: {'Content-type': "application/json"},
  //     body: jsonEncode(
  //       {
  //         "email": email,
  //         "otp": otpCode,
  //         "hash": otpHash,
  //       },
  //     ),
  //   );

  //   // Return the response parsed as a LoginResponseModel
  //   return loginResponseModel(response.body);
  // }

  // Registration method
  void registerUser() async {
    if (_formKey.currentState?.validate() ?? false) {
      var regBody = {
        "name": nameController.text,
        "email": emailController.text,
        "password": passwordController.text,
        "security": securityController.text
      };

      try {
        // Send the POST request
        var response = await http.post(
          Uri.parse(registration),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(regBody),
        );

        // Check for the response status
        if (response.statusCode == 200) {
          // If response is successful, decode the JSON
          var jsonResponse = jsonDecode(response.body);

          // Check for valid JSON response
          if (jsonResponse != null && jsonResponse['status'] != null) {
            if (jsonResponse['status']) {
              var myToken = jsonResponse['token'];
              prefs.setString('token', myToken);
 
              // Show success message
            } else {
              // Handle registration failure
              print("Registration failed: ${jsonResponse['message']}");
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content:
                        Text(jsonResponse['message'] ?? 'Registration failed')),
              );
            }
          } else {
            // Invalid response format
            print("Invalid response format: $jsonResponse");
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Invalid response from server')),
            );
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please enter the email again to verify your account!')),
          );
Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage(token: (){})));
          // Navigate to SignInPage after registration
          // Navigator.pushReplacement(
          //   context,
          //   MaterialPageRoute(
          //     builder: (context) => SignInPage(token: () {}),
          //   ),
          // );
        }
      } catch (e) {
        // Handle network or connection errors
        print("Network error: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Network error, please try again later')),
        );
      }
    } else {
      setState(() {
        _isNotValidate = true;
      });
    }
  }

  // Password generator
  String generatePassword() {
    String upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    String lower = 'abcdefghijklmnopqrstuvwxyz';
    String numbers = '1234567890';
    String symbols = '!@#\$%^&*()<>,./';

    String password = '';
    int passLength = 20;
    String seed = upper + lower + numbers + symbols;

    List<String> list = seed.split('').toList();
    Random rand = Random();

    for (int i = 0; i < passLength; i++) {
      int index = rand.nextInt(list.length);
      password += list[index];
    }
    return password;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(210, 255, 255, 255),
                Color.fromARGB(235, 255, 255, 255)
              ],
              begin: FractionalOffset.topLeft,
              end: FractionalOffset.bottomCenter,
              stops: [0.0, 0.8],
              tileMode: TileMode.mirror,
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey, // Attach the form key for validation
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const SizedBox(
                      height: 90,
                    ),
                    const Text(
                      "CREATE YOUR ACCOUNT",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: Color.fromARGB(255, 2, 49, 129),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      width: 300,
                      child: TextFormField(
                        controller: nameController,
                        validator: validateName,
                        decoration: const InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          errorStyle: TextStyle(color: Colors.red),
                          hintText: "Name",
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10.0)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    SizedBox(
                      width: 300,
                      child: TextFormField(
                        controller: emailController,
                        validator: validateEmail,
                        decoration: const InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          errorStyle: TextStyle(color: Colors.red),
                          hintText: "Email",
                          // suffixIcon: TextButton(
                          //     onPressed: () => sendOTP(),
                          //     child: const Text("Send OTP")),
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10.0)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),




                    // SizedBox(
                    //   width: 300,
                    //   child:
                    //          ElevatedButton(
                    //             onPressed: () {
                    //               if (otpHash != null &&
                    //                   emailController.text.isNotEmpty) {
                    //                 Navigator.push(
                    //                   context,
                    //                   MaterialPageRoute(
                    //                     builder: (context) => OTPVerifyPage(
                    //                       email: emailController.text,
                    //                       otpHash: otpHash!,
                    //                     ),
                    //                   ),
                    //                 );
                    //               } else {
                    //                 print("something went wrong");
                    //               }
                    //             },
                    //             child: const Text("Verify OTP"))),






                      //  TextFormField(
                      //   controller: otpController,
                      //   validator: validateotp,
                      //   decoration: InputDecoration(
                      //       filled: true,
                      //       fillColor: Colors.white,
                      //       errorStyle: const TextStyle(color: Colors.red),
                      //       hintText: "Enter your OTP here!",
                      //       border: const OutlineInputBorder(
                      //         borderRadius:
                      //             BorderRadius.all(Radius.circular(10.0)),
                      //       ),
                      //       suffix: ElevatedButton(
                      //           onPressed: () {
                      //             if (otpHash != null &&
                      //                 emailController.text.isNotEmpty) {
                      //               Navigator.push(
                      //                 context,
                      //                 MaterialPageRoute(
                      //                   builder: (context) => OTPVerifyPage(
                      //                     email: emailController.text,
                      //                     otpHash: otpHash!,
                      //                   ),
                      //                 ),
                      //               );
                      //             } else {
                      //               print("something went wrong");
                      //             }
                      //           },
                      //           child: const Text("Verify OTP"))),
                      // ),
                    
                    const SizedBox(height: 5),
                    SizedBox(
                      width: 300,
                      child: TextFormField(
                        controller: passwordController,
                        validator: validatePassword,
                        obscureText: true,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.copy),
                            onPressed: () {
                              final data =
                                  ClipboardData(text: passwordController.text);
                              Clipboard.setData(data);
                            },
                          ),
                          prefixIcon: IconButton(
                            icon: const Icon(Icons.password),
                            onPressed: () {
                              String passGen = generatePassword();
                              passwordController.text = passGen;
                              setState(() {});
                            },
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          errorStyle: const TextStyle(color: Colors.red),
                          hintText: "Password",
                          border: const OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10.0)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    SizedBox(
                      width: 300,
                      child: TextFormField(
                        controller: securityController,
                        validator: validateSecurity,
                        decoration: const InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          errorStyle: TextStyle(color: Colors.red),
                          hintText: "Your Favourite Historical Figure?",
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10.0)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: () {
                        registerUser();
                        //sendOTP();
                       
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 60),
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
                          "REGISTER",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 220),
                    Stack(
                      children: [
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                     SignInPage(token: () {}),
                                    
                                ),
                              );
                            },
                            
                            child: Container(
  height: 35,
  color: Colors.black,
  
  child: const Center(
    child: Text.rich(
      TextSpan(
        text: "Already Registered! ",
        style: TextStyle(color: Colors.white,fontSize:16),
        children: [
          TextSpan(
            text: "Login",
            style: TextStyle(color: Color.fromARGB(255, 237, 250, 51)),
          ),
        ],
      ),
    ),
  ),
),
                          ),
                        ),
                      ],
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
