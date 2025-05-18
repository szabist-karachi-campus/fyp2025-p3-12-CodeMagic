import 'dart:convert';
import 'package:meals/models/login_response_model.dart';
import 'package:http/http.dart' as http;

class APIService {
  static var client = http.Client();

  static Future<LoginResponseModel> otpLogin(String email) async {
    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
    };

    var url = Uri.http("192.168.18.160:3000", "/otp-login");

    var response = await client.post(
      url,
      headers: requestHeaders,
      body: jsonEncode({"email": email}),
    );

    return loginResponseJson(response.body);
  }

  static Future<LoginResponseModel> verifyOtp(
    String email,
    String otpHash,
    String otpCode,
  ) async {
    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
    };

    var url = Uri.http("192.168.18.160:3000", "/otp-verify");

    var response = await client.post(
      url,
      headers: requestHeaders,
      body: jsonEncode({"email": email, "otp": otpCode, "hash": otpHash}),
    );

    return loginResponseJson(response.body);
  }
}








// import 'dart:convert';
// import 'package:meals/models/login_response_model.dart';
// import 'package:http/http.dart' as http;

// import 'config.dart';

// class APIService {
//   static var client = http.Client();

//   static Future<LoginResponseModel> otpLogin(String mobileNo) async {
//     Map<String, String> requestHeaders = {
//       'Content-Type': 'application/json',
//     };

//     var url = Uri.http(Config.apiURL, Config.otpLoginAPI);

//     var response = await client.post(
//       url,
//       headers: requestHeaders,
//       body: jsonEncode({"phone": mobileNo}),
//     );

//     return loginResponseJson(response.body);
//   }

//   static Future<LoginResponseModel> verifyOtp(
//     String mobileNo,
//     String otpHash,
//     String otpCode,
//   ) async {
//     Map<String, String> requestHeaders = {
//       'Content-Type': 'application/json',
//     };

//     var url = Uri.http(Config.apiURL, Config.verifyOTPAPI);

//     var response = await client.post(
//       url,
//       headers: requestHeaders,
//       body: jsonEncode({"phone": mobileNo, "otp": otpCode, "hash": otpHash}),
//     );

//     return loginResponseJson(response.body);
//   }
// }
