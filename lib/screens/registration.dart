// import 'dart:convert';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:meals/widgets/otp_login_page.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'loginPage.dart';
// import 'package:http/http.dart' as http;
// import '../widgets/config.dart';

// class Registration extends StatefulWidget {
//   const Registration({super.key});

//   @override
//   _RegistrationState createState() => _RegistrationState();
// }

// class _RegistrationState extends State<Registration> {
//   // Controllers for text fields
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   TextEditingController nameController = TextEditingController();
//   TextEditingController securityController = TextEditingController();
//   TextEditingController otpController = TextEditingController();

//   // SharedPreferences and form validation
//   late SharedPreferences prefs;
//   final _formKey = GlobalKey<FormState>();
//   bool _isNotValidate = false;
//   String otpCode = '';
//   String? otpHash;

//   @override
//   void initState() {
//     super.initState();
//     _initializePrefs();
//   }

//   Future<void> _initializePrefs() async {
//     prefs = await SharedPreferences.getInstance();
//   }

//   // Validation functions for fields
//   String? validateName(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Name is required';
//     }
//     if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
//       return 'Name should only contain letters';
//     }
//     return null;
//   }

//   String? validateEmail(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Email is required';
//     }
//     if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value)) {
//       return 'Enter a valid email';
//     }
//     return null;
//   }

//   String? validatePassword(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Password is required';
//     }
//     if (value.length < 8) {
//       return 'Password should be at least 8 characters';
//     }
//     return null;
//   }

//   String? validateSecurity(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Security question answer is required';
//     }
//     if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
//       return 'Answer should only contain letters';
//     }
//     return null;
//   }

//   String? validateotp(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'OTP is required';
//     }
//     if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
//       return 'Please enter valid OTP';
//     }
//     return null;
//   }

//   Future<void> sendOTP() async {
//     final response = await http.post(
//       Uri.parse("http://192.168.18.160:3000/otp-login"),
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({"email": emailController.text}),
//     );

//     if (response.statusCode == 200) {
//       var jsonResponse = jsonDecode(response.body);
//       //if(mounted){}
// setState(() {
//         otpHash = jsonResponse["hash"];
//       });
      
      

//       if (response.statusCode == 200) {
//         // Navigator.push(
//         //   context,
//         //   MaterialPageRoute(
//         //     builder: (context) => OTPVerifyPage(
//         //       email: emailController.text,
//         //       otpHash: response.body,
//         //     ),
//         //   ),
//         // );
//       }

//       print("OTP Sent Successfully!");
//     } else {
//       print("Failed to send OTP");
//     }
//   }


// void registerUser() async {
//   if (_formKey.currentState?.validate() ?? false) {
//     var regBody = {
//       "name": nameController.text,
//       "email": emailController.text,
//       "password": passwordController.text,
//       "security": securityController.text
//     };

//     try {
//       var response = await http.post(
//         Uri.parse(registration),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode(regBody),
//       );
// print("Response Code: ${response.statusCode}");
// print("Response Body: ${response.body}");

//       if (response.statusCode == 200) {
//         var jsonResponse = jsonDecode(response.body);

//         if (jsonResponse != null && jsonResponse['status'] != null) {
//           if (jsonResponse['status']) {
//             var myToken = jsonResponse['token'];
//             prefs.setString('token', myToken);

//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text('Registration successful')),
//             );

//             // Navigate to login screen
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => LoginPage(token: () {})),
//             );
//           } else {
//             // Specific check for email already in use
//             String message = jsonResponse['message'] ?? 'Registration failed';
//             print("Registration failed: $message");

//             if (message.toLowerCase().contains('email')) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Email already in use')),
//               );
//             } else {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text(message)),
//               );
//             }
//           }
//         } else {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => LoginPage(token: () {})),
//             );
//           print("Invalid response format: $jsonResponse");
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Please enter Email again for verification!')),
//           );
//         }
//       } if(response.statusCode == 409) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//               content:
//                   Text('Email already exists!   try a different email address')),
//         );

//         // Navigator.push(
//         //   context,
//         //   MaterialPageRoute(builder: (context) => LoginPage(token: () {})),
//         // );
//       }
//       if(response.statusCode == 408) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//               content:
//                   Text('Name already exists!   try a different Name')),
//         );

//         // Navigator.push(
//         //   context,
//         //   MaterialPageRoute(builder: (context) => LoginPage(token: () {})),
//         // );
//       }
//     } catch (e) {
//       print("Network error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Network error, please try again later')),
//       );
//     }
//   } else {
//     setState(() {
//       _isNotValidate = true;
//     });
//   }
// }


//   // Password generator
//   String generatePassword() {
//     String upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
//     String lower = 'abcdefghijklmnopqrstuvwxyz';
//     String numbers = '1234567890';
//     String symbols = '!@#\$%^&*()<>,./';

//     String password = '';
//     int passLength = 20;
//     String seed = upper + lower + numbers + symbols;

//     List<String> list = seed.split('').toList();
//     Random rand = Random();

//     for (int i = 0; i < passLength; i++) {
//       int index = rand.nextInt(list.length);
//       password += list[index];
//     }
//     return password;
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
//               colors: [
//                 Color.fromARGB(210, 255, 255, 255),
//                 Color.fromARGB(235, 255, 255, 255)
//               ],
//               begin: FractionalOffset.topLeft,
//               end: FractionalOffset.bottomCenter,
//               stops: [0.0, 0.8],
//               tileMode: TileMode.mirror,
//             ),
//           ),
//           child: Center(
//             child: SingleChildScrollView(
//               child: Form(
//                 key: _formKey, // Attach the form key for validation
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: <Widget>[
//                     const SizedBox(
//                       height: 90,
//                     ),
//                     const Text(
//                       "CREATE YOUR ACCOUNT",
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.w900,
//                         color: Color.fromARGB(255, 2, 49, 129),
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     SizedBox(
//                       width: 300,
//                       child: TextFormField(
//                         controller: nameController,
//                         validator: validateName,
//                         decoration: const InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white,
//                           errorStyle: TextStyle(color: Colors.red),
//                           hintText: "Name",
//                           border: OutlineInputBorder(
//                             borderRadius:
//                                 BorderRadius.all(Radius.circular(10.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     SizedBox(
//                       width: 300,
//                       child: TextFormField(
//                         controller: emailController,
//                         validator: validateEmail,
//                         decoration: const InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white,
//                           errorStyle: TextStyle(color: Colors.red),
//                           hintText: "Email",
//                           // suffixIcon: TextButton(
//                           //     onPressed: () => sendOTP(),
//                           //     child: const Text("Send OTP")),
//                           border: OutlineInputBorder(
//                             borderRadius:
//                                 BorderRadius.all(Radius.circular(10.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 5),




//                     const SizedBox(height: 5),
//                     SizedBox(
//                       width: 300,
//                       child: TextFormField(
//                         controller: passwordController,
//                         validator: validatePassword,
//                         obscureText: true,
//                         decoration: InputDecoration(
//                           suffixIcon: IconButton(
//                             icon: const Icon(Icons.copy),
//                             onPressed: () {
//                               final data =
//                                   ClipboardData(text: passwordController.text);
//                               Clipboard.setData(data);
//                             },
//                           ),
//                           prefixIcon: IconButton(
//                             icon: const Icon(Icons.password),
//                             onPressed: () {
//                               String passGen = generatePassword();
//                               passwordController.text = passGen;
//                               setState(() {});
//                             },
//                           ),
//                           filled: true,
//                           fillColor: Colors.white,
//                           errorStyle: const TextStyle(color: Colors.red),
//                           hintText: "Password",
//                           border: const OutlineInputBorder(
//                             borderRadius:
//                                 BorderRadius.all(Radius.circular(10.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     SizedBox(
//                       width: 300,
//                       child: TextFormField(
//                         controller: securityController,
//                         validator: validateSecurity,
//                         decoration: const InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white,
//                           errorStyle: TextStyle(color: Colors.red),
//                           hintText: "Your Favourite Historical Figure?",
//                           border: OutlineInputBorder(
//                             borderRadius:
//                                 BorderRadius.all(Radius.circular(10.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     GestureDetector(
//                       onTap: () {
//                         registerUser();
//                         //sendOTP();
                       
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 12, horizontal: 60),
//                         decoration: BoxDecoration(
//                           color: const Color.fromARGB(255, 2, 49, 129),
//                           borderRadius: BorderRadius.circular(12),
//                           boxShadow: [
//                             const BoxShadow(
//                               color: Colors.white,
//                               offset: Offset(-4, -4),
//                               blurRadius: 6,
//                             ),
//                             BoxShadow(
//                               color: Colors.grey.shade600,
//                               offset: const Offset(4, 4),
//                               blurRadius: 6,
//                             ),
//                           ],
//                         ),
//                         child: const Text(
//                           "REGISTER",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 220),
//                     Stack(
//                       children: [
//                         Align(
//                           alignment: Alignment.bottomCenter,
//                           child: GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                      SignInPage(token: () {}),
                                    
//                                 ),
//                               );
//                             },
                            
//                             child: Container(
//   height: 35,
//   color: Colors.black,
  
//   child: const Center(
//     child: Text.rich(
//       TextSpan(
//         text: "Already Registered! ",
//         style: TextStyle(color: Colors.white,fontSize:16),
//         children: [
//           TextSpan(
//             text: "Login",
//             style: TextStyle(color: Color.fromARGB(255, 237, 250, 51)),
//           ),
//         ],
//       ),
//     ),
//   ),
// ),
//                           ),
//                         ),
//                       ],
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
// }




















// import 'dart:convert';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:meals/widgets/otp_login_page.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'loginPage.dart';
// import 'package:http/http.dart' as http;
// import '../widgets/config.dart';

// class Registration extends StatefulWidget {
//   const Registration({super.key});

//   @override
//   _RegistrationState createState() => _RegistrationState();
// }

// class _RegistrationState extends State<Registration> {
//   // Controllers for text fields
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   TextEditingController nameController = TextEditingController();
//   TextEditingController securityController = TextEditingController();
//   TextEditingController otpController = TextEditingController();

//   // SharedPreferences and form validation
//   late SharedPreferences prefs;
//   final _formKey = GlobalKey<FormState>();
//   bool _isNotValidate = false;
//   String otpCode = '';
//   String? otpHash;
//   bool _obscurePassword = true; // <-- added for toggle password visibility

//   @override
//   void initState() {
//     super.initState();
//     _initializePrefs();
//   }

//   Future<void> _initializePrefs() async {
//     prefs = await SharedPreferences.getInstance();
//   }

//   // Validation functions for fields
//   String? validateName(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Name is required';
//     }
//     if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
//       return 'Name should only contain letters';
//     }
//     return null;
//   }

//   String? validateEmail(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Email is required';
//     }
//     if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value)) {
//       return 'Enter a valid email';
//     }
//     return null;
//   }

//   String? validatePassword(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Password is required';
//     }
//     if (value.length < 8) {
//       return 'Password should be at least 8 characters';
//     }
//     return null;
//   }

//   String? validateSecurity(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Security question answer is required';
//     }
//     if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
//       return 'Answer should only contain letters';
//     }
//     return null;
//   }

//   String? validateotp(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'OTP is required';
//     }
//     if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
//       return 'Please enter valid OTP';
//     }
//     return null;
//   }

//   Future<void> sendOTP() async {
//     final response = await http.post(
//       Uri.parse("http://192.168.18.160:3000/otp-login"),
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({"email": emailController.text}),
//     );

//     if (response.statusCode == 200) {
//       var jsonResponse = jsonDecode(response.body);
//       setState(() {
//         otpHash = jsonResponse["hash"];
//       });
//       print("OTP Sent Successfully!");
//     } else {
//       print("Failed to send OTP");
//     }
//   }

//   void registerUser() async {
//     if (_formKey.currentState?.validate() ?? false) {
//       var regBody = {
//         "name": nameController.text,
//         "email": emailController.text,
//         "password": passwordController.text,
//         "security": securityController.text
//       };

//       try {
//         var response = await http.post(
//           Uri.parse(registration),
//           headers: {"Content-Type": "application/json"},
//           body: jsonEncode(regBody),
//         );

//         print("Response Code: ${response.statusCode}");
//         print("Response Body: ${response.body}");

//         if (response.statusCode == 200) {
//           var jsonResponse = jsonDecode(response.body);

//           if (jsonResponse != null && jsonResponse['status'] != null) {
//             if (jsonResponse['status']) {
//               var myToken = jsonResponse['token'];
//               prefs.setString('token', myToken);

//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Registration successful')),
//               );

//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => LoginPage(token: () {})),
//               );
//             } else {
//               String message = jsonResponse['message'] ?? 'Registration failed';
//               if (message.toLowerCase().contains('email')) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Email already in use')),
//                 );
//               } else {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text(message)),
//                 );
//               }
//             }
//           } else {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => LoginPage(token: () {})),
//             );
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text('Please enter Email again for verification!')),
//             );
//           }
//         }

//         if (response.statusCode == 409) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text('Email already exists! Try a different email address'),
//             ),
//           );
//         }

//         if (response.statusCode == 408) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text('Name already exists! Try a different Name'),
//             ),
//           );
//         }
//       } catch (e) {
//         print("Network error: $e");
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Network error, please try again later')),
//         );
//       }
//     } else {
//       setState(() {
//         _isNotValidate = true;
//       });
//     }
//   }

//   String generatePassword() {
//     String upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
//     String lower = 'abcdefghijklmnopqrstuvwxyz';
//     String numbers = '1234567890';
//     String symbols = '!@#\$%^&*()<>,./';

//     String password = '';
//     int passLength = 20;
//     String seed = upper + lower + numbers + symbols;

//     List<String> list = seed.split('').toList();
//     Random rand = Random();

//     for (int i = 0; i < passLength; i++) {
//       int index = rand.nextInt(list.length);
//       password += list[index];
//     }
//     return password;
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
//               colors: [
//                 Color.fromARGB(210, 255, 255, 255),
//                 Color.fromARGB(235, 255, 255, 255)
//               ],
//               begin: FractionalOffset.topLeft,
//               end: FractionalOffset.bottomCenter,
//               stops: [0.0, 0.8],
//               tileMode: TileMode.mirror,
//             ),
//           ),
//           child: Center(
//             child: SingleChildScrollView(
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: <Widget>[
//                     const SizedBox(height: 90),
//                     const Text(
//                       "CREATE YOUR ACCOUNT",
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.w900,
//                         color: Color.fromARGB(255, 2, 49, 129),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     SizedBox(
//                       width: 300,
//                       child: TextFormField(
//                         controller: nameController,
//                         validator: validateName,
//                         decoration: const InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white,
//                           errorStyle: TextStyle(color: Colors.red),
//                           hintText: "Name",
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.all(Radius.circular(10.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     SizedBox(
//                       width: 300,
//                       child: TextFormField(
//                         controller: emailController,
//                         validator: validateEmail,
//                         decoration: const InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white,
//                           errorStyle: TextStyle(color: Colors.red),
//                           hintText: "Email",
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.all(Radius.circular(10.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 5),

//                     // ✅ PASSWORD FIELD WITH TOGGLE & COPY & GENERATE
//                     SizedBox(
//                       width: 300,
//                       child: TextFormField(
//                         controller: passwordController,
//                         validator: validatePassword,
//                         obscureText: _obscurePassword,
//                         decoration: InputDecoration(
//                           prefixIcon: IconButton(
//                             icon: const Icon(Icons.password),
//                             onPressed: () {
//                               String passGen = generatePassword();
//                               passwordController.text = passGen;
//                               setState(() {});
//                             },
//                           ),
//                           suffixIcon: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               IconButton(
//                                 icon: const Icon(Icons.copy),
//                                 onPressed: () {
//                                   final data =
//                                       ClipboardData(text: passwordController.text);
//                                   Clipboard.setData(data);
//                                 },
//                               ),
//                               IconButton(
//                                 icon: Icon(_obscurePassword
//                                     ? Icons.visibility_off
//                                     : Icons.visibility),
//                                 onPressed: () {
//                                   setState(() {
//                                     _obscurePassword = !_obscurePassword;
//                                   });
//                                 },
//                               ),
//                             ],
//                           ),
//                           filled: true,
//                           fillColor: Colors.white,
//                           errorStyle: const TextStyle(color: Colors.red),
//                           hintText: "Password",
//                           border: const OutlineInputBorder(
//                             borderRadius: BorderRadius.all(Radius.circular(10.0)),
//                           ),
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 5),
//                     SizedBox(
//                       width: 300,
//                       child: TextFormField(
//                         controller: securityController,
//                         validator: validateSecurity,
//                         decoration: const InputDecoration(
//                           filled: true,
//                           fillColor: Colors.white,
//                           errorStyle: TextStyle(color: Colors.red),
//                           hintText: "Your Favourite Historical Figure?",
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.all(Radius.circular(10.0)),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     GestureDetector(
//                       onTap: () {
//                         registerUser();
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 12, horizontal: 60),
//                         decoration: BoxDecoration(
//                           color: const Color.fromARGB(255, 2, 49, 129),
//                           borderRadius: BorderRadius.circular(12),
//                           boxShadow: [
//                             const BoxShadow(
//                               color: Colors.white,
//                               offset: Offset(-4, -4),
//                               blurRadius: 6,
//                             ),
//                             BoxShadow(
//                               color: Colors.grey.shade600,
//                               offset: const Offset(4, 4),
//                               blurRadius: 6,
//                             ),
//                           ],
//                         ),
//                         child: const Text(
//                           "REGISTER",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 220),
//                     Stack(
//                       children: [
//                         Align(
//                           alignment: Alignment.bottomCenter,
//                           child: GestureDetector(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       SignInPage(token: () {}),
//                                 ),
//                               );
//                             },
//                             child: Container(
//                               height: 35,
//                               color: Colors.black,
//                               child: const Center(
//                                 child: Text.rich(
//                                   TextSpan(
//                                     text: "Already Registered! ",
//                                     style: TextStyle(
//                                         color: Colors.white, fontSize: 16),
//                                     children: [
//                                       TextSpan(
//                                         text: "Login",
//                                         style: TextStyle(
//                                             color:
//                                                 Color.fromARGB(255, 237, 250, 51)),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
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
// }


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
  bool _obscurePassword = true; // <-- added for toggle password visibility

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
      Uri.parse("http://192.168.0.140:3000/otp-login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": emailController.text}),
    );

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      setState(() {
        otpHash = jsonResponse["hash"];
      });
      print("OTP Sent Successfully!");
    } else {
      print("Failed to send OTP");
    }
  }

  void registerUser() async {
    if (_formKey.currentState?.validate() ?? false) {
      var regBody = {
        "name": nameController.text,
        "email": emailController.text,
        "password": passwordController.text,
        "security": securityController.text
      };

      try {
        var response = await http.post(
          Uri.parse(registration),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode(regBody),
        );

        print("Response Code: ${response.statusCode}");
        print("Response Body: ${response.body}");

        if (response.statusCode == 200) {
          var jsonResponse = jsonDecode(response.body);

          if (jsonResponse != null && jsonResponse['status'] != null) {
            if (jsonResponse['status']) {
              var myToken = jsonResponse['token'];
              prefs.setString('token', myToken);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Registration successful')),
              );

              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => LoginPage(token: () {})),
              );
            } else {
              String message = jsonResponse['message'] ?? 'Registration failed';
              if (message.toLowerCase().contains('email')) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Email already in use')),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(message)),
                );
              }
            }
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LoginPage(token: () {})),
            );
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                  content: Text('Please enter Email again for verification!')),
            );
          }
        }

        if (response.statusCode == 409) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content:
                  Text('Email already exists! Try a different email address'),
            ),
          );
        }

        if (response.statusCode == 408) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Name already exists! Try a different Name'),
            ),
          );
        }
      } catch (e) {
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
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const SizedBox(height: 90),
                    const Text(
                      "CREATE YOUR ACCOUNT",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: Color.fromARGB(255, 2, 49, 129),
                      ),
                    ),
                    const SizedBox(height: 10),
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
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10.0)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),

                    // ✅ PASSWORD FIELD WITH TOGGLE & COPY & GENERATE
                    SizedBox(
                      width: 300,
                      child: TextFormField(
                        controller: passwordController,
                        validator: validatePassword,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          prefixIcon: IconButton(
                            icon: const Icon(Icons.password),
                            onPressed: () {
                              String passGen = generatePassword();
                              passwordController.text = passGen;
                              setState(() {});
                            },
                          ),
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.copy),
                                onPressed: () {
                                  final data = ClipboardData(
                                      text: passwordController.text);
                                  Clipboard.setData(data);
                                },
                              ),
                              IconButton(
                                icon: Icon(_obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                            ],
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
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 16),
                                    children: [
                                      TextSpan(
                                        text: "Login",
                                        style: TextStyle(
                                            color: Color.fromARGB(
                                                255, 237, 250, 51)),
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