// import 'package:flutter/material.dart';

// import 'package:meals/widgets/otp_verify_page.dart';
// import 'package:snippet_coder_utils/FormHelper.dart';
// import 'package:snippet_coder_utils/ProgressHUD.dart';
// import 'package:snippet_coder_utils/hex_color.dart';

// import 'api_service.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key, required token});

//   @override
//   _LoginPageState createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   String email = '';
//   bool enableBtn = false;
//   bool isAPIcallProcess = false;

//   @override
//   void initState() {
//     super.initState();
//     email = '';
//   }


//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: ProgressHUD(
//           inAsyncCall: isAPIcallProcess,
//           opacity: 0.3,
//           key: UniqueKey(),
//           child: loginUI(),
//         ),
//       ),
//     );
//   }


//   bool _isEmailValid(String email) {
//   final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
//   return emailRegex.hasMatch(email);
// }


//   Widget loginUI() {
//     return Scaffold(
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           IconButton(
//                     icon: const Icon(Icons.arrow_back),
//                     onPressed: () => Navigator.pop(context),
//                   ),
//           Image.network(
//             "https://i.imgur.com/bOCEVJg.png",
//             height: 180,
//             fit: BoxFit.contain,
//           ),
//           const Padding(
//             padding: EdgeInsets.only(top: 20),
//             child: Center(
//               child: Text(
//                 "Email Verification",
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           const Center(
//             child: Text(
//               "Enter your email we will send you OTP to verify",
//               style: TextStyle(
//                 fontSize: 14,
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           Padding(
//             padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 // Flexible(
//                 //   child: Container(
//                 //     height: 47,
//                 //     width: 50,
//                 //     margin: const EdgeInsets.fromLTRB(0, 10, 3, 32),
//                 //     //padding: EdgeInsets.fromLTRB(0, 10, 0, 50),
//                 //     decoration: BoxDecoration(
//                 //       borderRadius: BorderRadius.circular(4),
//                 //       border: Border.all(
//                 //         color: Colors.grey,
//                 //       ),
//                 //     ),
//                 //     //child: 
//                 //     // const Center(
//                 //     //   child: Text(
//                 //     //     "+91",
//                 //     //     style: TextStyle(
//                 //     //       color: Colors.black,
//                 //     //       fontWeight: FontWeight.bold,
//                 //     //     ),
//                 //     //   ),
//                 //     // ),
//                 //   ),
//                 // ),
//                 Flexible(
//                   flex: 5,
//                   child: TextFormField(
//                     maxLines: 1,
//                     maxLength: 50,
//                     decoration: const InputDecoration(
//                       contentPadding: EdgeInsets.all(6),
//                       hintText: "Email Address",
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(
//                           color: Colors.grey,
//                           width: 1,
//                         ),
//                       ),
//                       border: OutlineInputBorder(
//                         borderSide: BorderSide(
//                           color: Colors.grey,
//                           width: 1,
//                         ),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(
//                           color: Colors.grey,
//                           width: 1,
//                         ),
//                       ),
//                     ),
//                     onChanged: (String value) {
//                       if (value.length > 8) {
//                         email = value;
//                         enableBtn = true;
//                       }
//                     },
//                     validator: (value) {
//                      if (value == null || value.isEmpty) {
//     return 'Email is required';
//   } else if (!_isEmailValid(value)) {
//     return 'Enter a valid email';
//   }
//   return null;
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Center(
//             child: FormHelper.submitButton(
//               "Continue",
//               () async {
//                 if (enableBtn) {
//                   setState(() {
//                     isAPIcallProcess = true;
//                   });

//                   APIService.otpLogin(email).then((response) async {
//                     setState(() {
//                       isAPIcallProcess = false;
//                     });

//                     if (response.data != null) {
//                       Navigator.pushAndRemoveUntil(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => OTPVerifyPage(
//                             otpHash: response.data,
//                             email: email,
//                           ),
//                         ),
//                         (route) => false,
//                       );
//                     }
//                   });
//                 }
//               },
//               btnColor: HexColor("#023181"),
//               borderColor: HexColor("#023181"),
//               txtColor: HexColor(
//                 "#FFFFFF",
//               ),
//               borderRadius: 20,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }








import 'package:flutter/material.dart';
import 'package:meals/widgets/otp_verify_page.dart';
import 'package:snippet_coder_utils/FormHelper.dart';
import 'package:snippet_coder_utils/ProgressHUD.dart';
import 'package:snippet_coder_utils/hex_color.dart';
import 'api_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required token});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String email = '';
  bool enableBtn = false;
  bool isAPIcallProcess = false;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    email = '';
  }

  bool _isEmailValid(String email) {
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return emailRegex.hasMatch(email);
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isAPIcallProcess = true;
      });

      try {
        final response = await APIService.otpLogin(email);
        setState(() {
          isAPIcallProcess = false;
        });

        if (response.data != null) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => OTPVerifyPage(
                otpHash: response.data,
                email: email,
              ),
            ),
            (route) => false,
          );
        } else {
          _showErrorDialog("Invalid server response. Try again later.");
        }
      } catch (e) {
        setState(() {
          isAPIcallProcess = false;
        });
        _showErrorDialog("Something went wrong: ${e.toString()}");
      }
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Error"),
        content: Text(message),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: ProgressHUD(
          inAsyncCall: isAPIcallProcess,
          opacity: 0.3,
          key: UniqueKey(),
          child: loginUI(),
        ),
      ),
    );
  }

  Widget loginUI() {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // 🔙 Back Button
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Image.network(
                  "https://i.imgur.com/bOCEVJg.png",
                  height: 180,
                  fit: BoxFit.contain,
                ),
                const Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Center(
                    child: Text(
                      "Email Verification",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    "Enter your email we will send you OTP to verify",
                    style: TextStyle(
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                  child: TextFormField(
                    maxLines: 1,
                    maxLength: 50,
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.all(6),
                      hintText: "Email Address",
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey,
                          width: 1,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey,
                          width: 1,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey,
                          width: 1,
                        ),
                      ),
                    ),
                    onChanged: (String value) {
                      setState(() {
                        email = value;
                        enableBtn = _isEmailValid(value);
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email is required';
                      } else if (!_isEmailValid(value)) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),
                ),
                Center(
                  child: FormHelper.submitButton(
                    "Continue",
                    enableBtn ? _submitForm : () {},
                    btnColor: HexColor("#023181"),
                    borderColor: HexColor("#023181"),
                    txtColor: HexColor("#FFFFFF"),
                    borderRadius: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
