import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:meals/screens/loginPage.dart';
import 'package:meals/screens/tabs.dart';
import 'package:meals/widgets/notification.dart';
import 'package:provider/provider.dart' as provider;
import 'package:shared_preferences/shared_preferences.dart';

final theme = ThemeData(
  useMaterial3: true,
  // colorScheme: ColorScheme.fromSeed(
  //   brightness: Brightness.dark, 
  //   seedColor: const Color.fromARGB(255, 9, 95, 243),
  // ),

  textTheme: GoogleFonts.latoTextTheme(),
);

// final theme1 = ThemeData(
//     primaryColor: Colors.amber,
//     colorScheme: ColorScheme.fromSeed(
//         seedColor: const Color.fromARGB(255, 255, 34, 203)));

void main() async {
 WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();

  SharedPreferences prefs = await SharedPreferences.getInstance();
  runApp(ProviderScope(
      child: App(
    token: prefs.getString('token'),
  )));
}

class App extends StatelessWidget {
  final token;
  const App({
    @required this.token,
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return  provider.MultiProvider(
      providers: [
          provider.ChangeNotifierProvider(create: (_) => NotificationService())
        ],
      child: MaterialApp(
        //color: Colors.amber,
        debugShowCheckedModeBanner: false,
        // theme: theme,
//home: LoginPage(),
         

         home:(token != null && JwtDecoder.isExpired(token) == false)
            ? TabsScreen(token: token)
            : SignInPage(
                token:
                    token, ///////////////////////////////////////////////CHANGES MADE HERE!!!!!!!!!!!!!!!!!!
              ),







        // home: SignInPage(token: token),
        ));
        
        
  }
}
