// import 'package:flutter/material.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();

//   // void _login() {
//   //   if (_formKey.currentState.validate()) {
//   //     // Call the API to log in
//   //     Navigator.pushNamed(context, '/home');
//   //   }
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Text(
//                 'Mindvalley',
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//               const Text(
//                 'Step Into Your Greatness',
//                 style: TextStyle(fontSize: 18, color: Colors.grey),
//               ),
//               const SizedBox(height: 20),
//               Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     TextFormField(
//                       controller: _emailController,
//                       decoration: const InputDecoration(
//                         labelText: 'Email',
//                         border: OutlineInputBorder(),
//                       ),
//                       // validator: (value) {
//                       //   if (value.isEmpty) {
//                       //     return 'Please enter an email';
//                       //   }
//                       //   return null;
//                       // },
//                     ),
//                     const SizedBox(height: 10),
//                     TextFormField(
//                       controller: _passwordController,
//                       obscureText: true,
//                       decoration: const InputDecoration(
//                         labelText: 'Password',
//                         border: OutlineInputBorder(),
//                       ),
//                       // validator: (value) {
//                       //   if (value.isEmpty) {
//                       //     return 'Please enter a password';
//                       //   }
//                       //   return null;
//                       // },
//                     ),
//                     const SizedBox(height: 10),
//                     ElevatedButton(
//                       onPressed: () {},
//                       child: const Text('Log In'),
//                     ),
//                     const SizedBox(height: 10),
//                     TextButton(
//                       onPressed: () {
//                         Navigator.pushNamed(context, '/forgot_password');
//                       },
//                       child: const Text('Forgot Password?'),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 20),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text('Don\'t have an account?'),
//                   TextButton(
//                     onPressed: () {
//                       Navigator.pushNamed(context, '/sign_up');
//                     },
//                     child: const Text('Sign Up'),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
