// import 'package:flutter/material.dart';
// import 'package:meals/screens/loginPage.dart';
// import 'package:sms_autofill/sms_autofill.dart';
// import 'package:snippet_coder_utils/FormHelper.dart';
// import 'package:snippet_coder_utils/ProgressHUD.dart';
// import 'package:snippet_coder_utils/hex_color.dart';

// import 'api_service.dart';

// class OTPVerifyPage extends StatefulWidget {
//   final String? email;
//   final String? otpHash;
//   final String? token;

//   const OTPVerifyPage({super.key, this.email, this.otpHash , this.token});

//   @override
//   _OTPVerifyPageState createState() => _OTPVerifyPageState();
// }

// class _OTPVerifyPageState extends State<OTPVerifyPage> {
//   bool enableResendBtn = false;
//   String _otpCode = "";
//   final int _otpCodeLength = 4;
//   bool _enableButton = false;
//   late FocusNode myFocusNode;
//   bool isAPIcallProcess = false;

//   @override
//   void initState() {
//     super.initState();
//     myFocusNode = FocusNode();

//     // Ensure the auto-fill listens for code only when it's needed
//     SmsAutoFill().listenForCode();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: ProgressHUD(
//           inAsyncCall: isAPIcallProcess,
//           opacity: 0.3,
//           key: UniqueKey(),
//           child: otpVerify(),
//         ),
//       ),
//     );
//   }

//   Widget otpVerify() {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         // Image.network(
//         //   "https://i.imgur.com/6aiRpKT.png",
//         //   height: 180,
//         //   fit: BoxFit.contain,
//         // ),
//         const Padding(
//           padding: EdgeInsets.only(top: 20),
//           child: Center(
//             child: Text(
//               "OTP Verification",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         Center(
//           child: Text(
//             "Enter OTP code sent to you ${widget.email}",
//             maxLines: 2,
//             style: const TextStyle(
//               fontSize: 14,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
//           child: PinFieldAutoFill(
//             focusNode: myFocusNode,
//             decoration: UnderlineDecoration(
//               textStyle: const TextStyle(fontSize: 20, color: Colors.black),
//               colorBuilder: FixedColorBuilder(Colors.black.withOpacity(0.3)),
//             ),
//             currentCode: _otpCode,
//             codeLength: _otpCodeLength,
//             onCodeSubmitted: (code) {
//               setState(() {
//                 _otpCode = code ?? "";
//               });
//             },
//             onCodeChanged: (code) {
//               if (code!.length == _otpCodeLength) {
//                 // Update state after code change
//                 WidgetsBinding.instance!.addPostFrameCallback((_) {
//                   setState(() {
//                     _otpCode = code;
//                     _enableButton = _otpCode.length == _otpCodeLength;
//                   });
//                 });
//               }
//             },
//           ),
//         ),
//         const SizedBox(height: 20),
//         Center(
//           // child: FormHelper.submitButton(
//           //   "Continue",
//           //   _enableButton ? _handleSubmit : () {},
//           //   btnColor: HexColor("#78D0B1"),
//           //   borderColor: HexColor("#78D0B1"),
//           //   txtColor: HexColor("#000000"),
//           //   borderRadius: 20,
//           // ),
//           child: ElevatedButton(
//   onPressed: _enableButton ? _handleSubmit : null, // Fully disables button
//   style: ElevatedButton.styleFrom(
//     backgroundColor: HexColor("#023181"),
    
//     foregroundColor: Colors.black,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.circular(20),
//     ),
//     padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//   ),
//   child: const Text(
//     "Continue",
//     style: TextStyle(fontSize: 16 ,color: Colors.white),
//   ),
// ),

//         ),
//       ],
//     );
//   }

// //   void _handleSubmit() {
// //     if (_enableButton) {
// //       setState(() {
// //         isAPIcallProcess = true;
// //       });

// //       APIService.verifyOtp(widget.email!, widget.otpHash!, _otpCode).then((response) {
// //         setState(() {
// //           isAPIcallProcess = false;
// //         });


// // // widget.otpHash == hashCode &&
// //         if (response.data != null && response.data == "Success" && response.message =="Success" ) {
// //           ScaffoldMessenger.of(context).showSnackBar(
// //             const SnackBar(content: Text('Email Successfully Verified!')),
// //           );
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(builder: (context) => SignInPage(token:(){}) ),
// //           );
// //         } else if(response.message =="error") {
// //           ScaffoldMessenger.of(context).showSnackBar(
// //             const SnackBar(content: Text('Email not Verified Unfortunately!')),
// //           );
// //         }
// //       });
// //     }
// //   }






// void _handleSubmit() {
//   if (_enableButton) {
//     setState(() {
//       isAPIcallProcess = true;
//     });

//     APIService.verifyOtp(widget.email!, widget.otpHash!, _otpCode).then((response) {
//       setState(() {
//         isAPIcallProcess = false;
//       });

//       if (response.data != null && response.data == "Success" && response.message == "Success") {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Email Successfully Verified!')),
//         );
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => SignInPage(token: () {})),
//         );
//       } else if (response.message == "error") {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Email not Verified Unfortunately!')),
//         );

//         // ❗ Reset OTP code and re-enable input
//         setState(() {
//           _otpCode = "";
//           _enableButton = false;
//         });

//         // Refocus to show keyboard again
//         myFocusNode.requestFocus();
//       }
//     });
//   }
// }


//   @override
//   void dispose() {
//     SmsAutoFill().unregisterListener();
//     myFocusNode.dispose();
//     super.dispose();
//   }
// }





























import 'package:flutter/material.dart';
import 'package:sms_autofill/sms_autofill.dart';

import 'api_service.dart';
import 'package:meals/screens/loginPage.dart';

class OTPVerifyPage extends StatefulWidget {
  final String? email;
  final String? otpHash;
  final String? token;

  const OTPVerifyPage({super.key, this.email, this.otpHash, this.token});

  @override
  _OTPVerifyPageState createState() => _OTPVerifyPageState();
}

class _OTPVerifyPageState extends State<OTPVerifyPage> {
  String _otpCode = "";
  final int _otpCodeLength = 4;
  bool _enableButton = false;
  bool isLoading = false;
  late FocusNode myFocusNode;

  @override
  void initState() {
    super.initState();
    myFocusNode = FocusNode();
    SmsAutoFill().listenForCode();
  }

  @override
  void dispose() {
    SmsAutoFill().unregisterListener();
    myFocusNode.dispose();
    super.dispose();
  }

  void _handleSubmit() async {
    if (!_enableButton) return;

    setState(() {
      isLoading = true;
    });

    final response = await APIService.verifyOtp(widget.email!, widget.otpHash!, _otpCode);

    setState(() {
      isLoading = false;
    });

    if (response.data == "Success" && response.message == "Success") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email Successfully Verified!')),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => SignInPage(token: () {})),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email not Verified Unfortunately!')),
      );

      // Reset OTP input
      setState(() {
        _otpCode = "";
        _enableButton = false;
      });
      myFocusNode.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            _buildOtpContent(),
            if (isLoading)
              Container(
                color: Colors.black.withOpacity(0.3),
                child: const Center(child: CircularProgressIndicator()),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOtpContent() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "OTP Verification",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "Enter OTP code sent to ${widget.email}",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 20),
            PinFieldAutoFill(
              focusNode: myFocusNode,
              decoration: UnderlineDecoration(
                textStyle: const TextStyle(fontSize: 20, color: Colors.black),
                colorBuilder: FixedColorBuilder(Colors.black.withOpacity(0.3)),
              ),
              currentCode: _otpCode,
                codeLength: _otpCodeLength,
             onCodeChanged: (code) {
  if (code == null || code.isEmpty) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _otpCode = "";
          _enableButton = false;
        });
      }
    });
    return;
  }

  if (code.length == _otpCodeLength) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _otpCode = code;
          _enableButton = true;
        });
      }
    });
  }
},
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _enableButton ? _handleSubmit : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade800,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              child: const Text("Continue", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}








// import 'package:flutter/material.dart';
// import 'package:meals/screens/loginPage.dart';
// import 'package:sms_autofill/sms_autofill.dart';
// import 'package:snippet_coder_utils/ProgressHUD.dart';
// import 'package:snippet_coder_utils/hex_color.dart';

// import 'api_service.dart';

// class OTPVerifyPage extends StatefulWidget {
//   final String? email;
//   final String? otpHash;
//   final String? token;

//   const OTPVerifyPage({super.key, this.email, this.otpHash, this.token});

//   @override
//   _OTPVerifyPageState createState() => _OTPVerifyPageState();
// }

// class _OTPVerifyPageState extends State<OTPVerifyPage> {
//   bool enableResendBtn = false;
//   String _otpCode = "";
//   final int _otpCodeLength = 4;
//   bool _enableButton = false;
//   late FocusNode myFocusNode;
//   bool isAPIcallProcess = false;

//   @override
//   void initState() {
//     super.initState();
//     myFocusNode = FocusNode();
//     SmsAutoFill().listenForCode();
//   }

//   @override
//   void dispose() {
//     SmsAutoFill().unregisterListener();
//     myFocusNode.dispose();
//     super.dispose();
//   }

//   void _handleSubmit() {
//     if (_enableButton) {
//       setState(() {
//         isAPIcallProcess = true;
//       });

//       APIService.verifyOtp(widget.email!, widget.otpHash!, _otpCode).then((response) {
//         if (!mounted) return;
//         setState(() {
//           isAPIcallProcess = false;
//         });

//         if (response.data != null &&
//             response.data == "Success" &&
//             response.message == "Success") {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Email Successfully Verified!')),
//           );
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => SignInPage(token: () {})),
//           );
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Email not Verified Unfortunately!')),
//           );

//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             if (!mounted) return;
//             setState(() {
//               _otpCode = "";
//               _enableButton = false;
//             });
//             myFocusNode.requestFocus();
//           });
//         }
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: ProgressHUD(
//           inAsyncCall: isAPIcallProcess,
//           opacity: 0.3,
//           key: UniqueKey(),
//           child: otpVerify(),
//         ),
//       ),
//     );
//   }

//   Widget otpVerify() {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         const Padding(
//           padding: EdgeInsets.only(top: 20),
//           child: Center(
//             child: Text(
//               "OTP Verification",
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         Center(
//           child: Text(
//             "Enter OTP code sent to you ${widget.email}",
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 14),
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
//           child: PinFieldAutoFill(
//             focusNode: myFocusNode,
//             decoration: UnderlineDecoration(
//               textStyle: const TextStyle(fontSize: 20, color: Colors.black),
//               colorBuilder: FixedColorBuilder(Colors.black.withOpacity(0.3)),
//             ),
//             currentCode: _otpCode,
//             codeLength: _otpCodeLength,
//             onCodeChanged: (code) {
//               if (code == null || code.isEmpty) {
//                 WidgetsBinding.instance.addPostFrameCallback((_) {
//                   if (!mounted) return;
//                   setState(() {
//                     _otpCode = "";
//                     _enableButton = false;
//                   });
//                 });
//               } else if (code.length == _otpCodeLength) {
//                 WidgetsBinding.instance.addPostFrameCallback((_) {
//                   if (!mounted) return;
//                   setState(() {
//                     _otpCode = code;
//                     _enableButton = true;
//                   });
//                 });
//               }
//             },
//           ),
//         ),
//         const SizedBox(height: 20),
//         Center(
//           child: ElevatedButton(
//             onPressed: _enableButton ? _handleSubmit : null,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: HexColor("#023181"),
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
//             ),
//             child: const Text(
//               "Continue",
//               style: TextStyle(fontSize: 16),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:meals/screens/loginPage.dart';
// import 'package:sms_autofill/sms_autofill.dart';
// import 'package:snippet_coder_utils/FormHelper.dart';
// import 'package:snippet_coder_utils/ProgressHUD.dart';
// import 'package:snippet_coder_utils/hex_color.dart';

// import 'api_service.dart';


// class OTPVerifyPage extends StatefulWidget {
//   final String? email;
//   final String? otpHash;

//   const OTPVerifyPage({super.key, this.email, this.otpHash});

//   @override
//   _OTPVerifyPageState createState() => _OTPVerifyPageState();
// }

// class _OTPVerifyPageState extends State<OTPVerifyPage> {
//   bool enableResendBtn = false;
//   String _otpCode = "";
//   final int _otpCodeLength = 4;
//   bool _enableButton = false;
//   late FocusNode myFocusNode;
//   bool isAPIcallProcess = false;

//   @override
//   void initState() {
//     super.initState();
//     myFocusNode = FocusNode();
//     myFocusNode.requestFocus();

//     // Ensure SmsAutoFill is initialized
//     SmsAutoFill().listenForCode.call();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: ProgressHUD(
//           inAsyncCall: isAPIcallProcess,
//           opacity: 0.3,
//           key: UniqueKey(),
//           child: otpVerify(),
//         ),
//       ),
//     );
//   }

//   Widget otpVerify() {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Image.network(
//           "https://i.imgur.com/6aiRpKT.png",
//           height: 180,
//           fit: BoxFit.contain,
//         ),
//         const Padding(
//           padding: EdgeInsets.only(top: 20),
//           child: Center(
//             child: Text(
//               "OTP Verification",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         Center(
//           child: Text(
//             "Enter OTP code sent to you ${widget.email}",
//             maxLines: 2,
//             style: const TextStyle(
//               fontSize: 14,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
//           child: PinFieldAutoFill(
//             focusNode: myFocusNode,
//             decoration: UnderlineDecoration(
//               textStyle: const TextStyle(fontSize: 20, color: Colors.black),
//               colorBuilder: FixedColorBuilder(Colors.black.withOpacity(0.3)),
//             ),
//             currentCode: _otpCode,
//             codeLength: _otpCodeLength,
//             onCodeSubmitted: (code) {},
//             onCodeChanged: (code) {
//               if (code!.length == _otpCodeLength) {
//                 // Schedule setState after the frame
//                 WidgetsBinding.instance!.addPostFrameCallback((_) {
//                   setState(() {
//                    // _otpCode = code;
// //_enableButton = true;
//   _otpCode = code ?? "";
//     _enableButton = _otpCode.length == _otpCodeLength;
//                   });
//                 });
//               }
             
//   //               setState(() {
//   //   _otpCode = code ?? "";
//   //   _enableButton = _otpCode.length == _otpCodeLength;
//   // });
//             },
//           ),
//         ),
//         const SizedBox(height: 20),
//         Center(
//           child: FormHelper.submitButton(
//             "Continue",
//             () {
//               if (_enableButton) {
//                 setState(() {
//                   isAPIcallProcess = true;
//                 });

//                 APIService.verifyOtp(widget.email!, widget.otpHash!, _otpCode)
//                     .then((response) {
//                   setState(() {
//                     isAPIcallProcess = false;
//                   });

//                   if (response.data != null) {
//                            ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//               content: Text('Email Successfully Verified!')),
//         );
//                     Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) =>  SignInPage(token: (){},),
//                         ));
//                   } else {
//                     // Handle response error
//                      ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//               content: Text('Email not Verified Unfortunately!')),
//         );
//                   }
//                 });
//               }
//             },
//             btnColor: HexColor("#78D0B1"),
//             borderColor: HexColor("#78D0B1"),
//             txtColor: HexColor("#000000"),
//             borderRadius: 20,
//           ),
//         ),
//       ],
//     );
//   }

//   @override
//   void dispose() {
//     SmsAutoFill().unregisterListener();
//     myFocusNode.dispose();
//     super.dispose();
//   }
// }

























// import 'package:flutter/material.dart';

// import 'package:sms_autofill/sms_autofill.dart';
// import 'package:snippet_coder_utils/FormHelper.dart';
// import 'package:snippet_coder_utils/ProgressHUD.dart';
// import 'package:snippet_coder_utils/hex_color.dart';
// import '';

// import 'api_service.dart';
// import 'config.dart';

// class OTPVerifyPage extends StatefulWidget {
//   final String? mobileNo;
//   final String? otpHash;

//   OTPVerifyPage({this.mobileNo, this.otpHash});

//   @override
//   _OTPVerifyPageState createState() => _OTPVerifyPageState();
// }

// class _OTPVerifyPageState extends State<OTPVerifyPage> {
//   bool enableResendBtn = false;
//   String _otpCode = "";
//   final int _otpCodeLength = 4;
//   bool _enableButton = false;
//   //var autoFill;
//   late FocusNode myFocusNode;
//   bool isAPIcallProcess = false;

//   @override
//   void initState() {
//     super.initState();
//     myFocusNode = FocusNode();
//     myFocusNode.requestFocus();

//     SmsAutoFill().listenForCode.call();

//     // autoFill = PinFieldAutoFill(
//     //   decoration: UnderlineDecoration(
//     //     textStyle: const TextStyle(fontSize: 20, color: Colors.black),
//     //     colorBuilder: FixedColorBuilder(Colors.black.withOpacity(0.3)),
//     //   ),
//     //   currentCode: _otpCode,
//     //   codeLength: _otpCodeLength,
//     //   onCodeSubmitted: (code) {},
//     //   onCodeChanged: (code) {
//     //     print(code);
//     //     if (code!.length == _otpCodeLength) {
//     //       _otpCode = code;
//     //       _enableButton = true;
//     //       FocusScope.of(context).requestFocus(FocusNode());
//     //     }
//     //   },
//     // );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: ProgressHUD(
//           child: otpVerify(),
//           inAsyncCall: isAPIcallProcess,
//           opacity: 0.3,
//           key: UniqueKey(),
//         ),
//       ),
//     );
//   }

//   Widget otpVerify() {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Image.network(
//           "https://i.imgur.com/6aiRpKT.png",
//           height: 180,
//           fit: BoxFit.contain,
//         ),
//         const Padding(
//           padding: EdgeInsets.only(top: 20),
//           child: Center(
//             child: Text(
//               "OTP Verification",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         Center(
//           child: Text(
//             "Enter OTP code sent to you mobile \n+91-${widget.mobileNo}",
//             maxLines: 2,
//             style: const TextStyle(
//               fontSize: 14,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
//           //child: autoFill,
//           child: PinFieldAutoFill(
//             decoration: UnderlineDecoration(
//               textStyle: const TextStyle(fontSize: 20, color: Colors.black),
//               colorBuilder: FixedColorBuilder(Colors.black.withOpacity(0.3)),
//             ),
//             currentCode: _otpCode,
//             codeLength: _otpCodeLength,
//             onCodeSubmitted: (code) {},
//             onCodeChanged: (code) {
//               print(code);
//               if (code!.length == _otpCodeLength) {
//                 _otpCode = code;
//                 _enableButton = true;
//                 FocusScope.of(context).requestFocus(FocusNode());
//               }
//             },
//           ),
//         ),
//         const SizedBox(height: 20),
//         Center(
//           child: FormHelper.submitButton(
//             "Continue",
//             () {
//               if (_enableButton) {
//                 setState(() {
//                   isAPIcallProcess = true;
//                 });

//                 APIService.verifyOtp(
//                         widget.mobileNo!, widget.otpHash!, _otpCode)
//                     .then((response) {
//                   setState(() {
//                     isAPIcallProcess = false;
//                   });

//                   if (response.data != null) {
//                     //REDIRECT TO HOME SCREEN
//                     FormHelper.showSimpleAlertDialog(
//                       context,
//                       Config.appName,
//                       response.message,
//                       "OK",
//                       () {
//                         Navigator.pop(context);
//                       },
//                     );
//                   } else {
//                     FormHelper.showSimpleAlertDialog(
//                       context,
//                       Config.appName,
//                       response.message,
//                       "OK",
//                       () {
//                         Navigator.pop(context);
//                       },
//                     );
//                   }
//                 });
//               }
//             },
//             btnColor: HexColor("#78D0B1"),
//             borderColor: HexColor("#78D0B1"),
//             txtColor: HexColor(
//               "#000000",
//             ),
//             borderRadius: 20,
//           ),
//         ),
//       ],
//     );
//   }

//   @override
//   void dispose() {
//     SmsAutoFill().unregisterListener();
//     myFocusNode.dispose();
//     super.dispose();
//   }
// }

// class CodeAutoFillTestPage extends StatefulWidget {
//   @override
//   _CodeAutoFillTestPageState createState() => _CodeAutoFillTestPageState();
// }

// class _CodeAutoFillTestPageState extends State<CodeAutoFillTestPage>
//     with CodeAutoFill {
//   String? appSignature;
//   String? otpCode;

//   @override
//   void codeUpdated() {
//     setState(() {
//       otpCode = code!;
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     listenForCode();

//     SmsAutoFill().getAppSignature.then((signature) {
//       setState(() {
//         appSignature = signature;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     cancel();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final textStyle = TextStyle(fontSize: 18);

//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Listening for code"),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: <Widget>[
//           Padding(
//             padding: const EdgeInsets.fromLTRB(32, 32, 32, 0),
//             child: Text(
//               "This is the current app signature: $appSignature",
//             ),
//           ),
//           const Spacer(),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 32),
//             child: Builder(
//               builder: (_) {
//                 if (otpCode == null) {
//                   return Text("Listening for code...", style: textStyle);
//                 }
//                 return Text("Code Received: $otpCode", style: textStyle);
//               },
//             ),
//           ),
//           const Spacer(),
//         ],
//       ),
//     );
//   }
// }
