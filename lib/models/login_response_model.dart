// // import 'dart:convert';

// // LoginResponseModel loginResponseJson(String str) =>
// //     LoginResponseModel.fromJson(json.decode(str));

// // class LoginResponseModel {
// //   LoginResponseModel({
// //      required this.success,
// //     required this.message,
// //     required this.data,
// //   });
// //    late final bool success;
// //   late final String message;
// //   late final String? data;

// //   LoginResponseModel.fromJson(Map<String, dynamic> json) {
// //      success = json['success'] is bool
// //         ? json['success']
// //         : json['success'].toString().toLowerCase() == 'true';

// //     message = json['message'];
// //     data = json['data'];
// //   }

// //   Map<String, dynamic> toJson() {
// //     final data = <String, dynamic>{};
// //     data['success'] = success;
// //     data['message'] = message;
// //     data['data'] = data;
// //     return data;
// //   }
// // }





// import 'dart:convert';

// class LoginResponseModel {
//   //final bool success;
//   final dynamic data;
//   final String? message;

//   LoginResponseModel({
//    // required this.success,
//     this.data,
//     this.message,
//   });

//   factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
//     return LoginResponseModel(
//      // success: json['success'],
//       data: json['data'],
//       message: json['message'],
//     );
//   }
// }

// LoginResponseModel loginResponseJson(String str) =>
//     LoginResponseModel.fromJson(json.decode(str));








import 'dart:convert';

LoginResponseModel loginResponseJson(String str) =>
    LoginResponseModel.fromJson(json.decode(str));

class LoginResponseModel {
  LoginResponseModel({
    required this.message,
    required this.data,
  });
  late final String message;
  late final String? data;

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['message'] = message;
    data['data'] = data;
    return data;
  }
}
