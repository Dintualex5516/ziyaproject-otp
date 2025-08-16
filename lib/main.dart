import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ziyaproject/service/authentication.dart';
import 'package:ziyaproject/views/login&signup pages/loginscreen.dart';
import 'package:ziyaproject/views/login&signup pages/signupmain.dart';
import 'package:ziyaproject/views/login&signup pages/forgot_pass.dart';
import 'package:ziyaproject/views/login&signup pages/socialmedia confirm.dart';
import 'package:ziyaproject/views/homescreen/home.dart';
import 'package:ziyaproject/firebase_options.dart';

import 'package:ziyaproject/widgets/splashscreen.dart'; 
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ziya Project',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: SplashScreen(), 
      routes: {
        '/login': (_) => LoginScreen(),
        '/signup': (_) => SignupInitialPage(),
        '/home': (_) => HomeScreen(),
        '/forgot-password': (_) => ForgotPasswordPage(),
      },
    );
  }
}


























// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:ziyaproject/service/authentication.dart';
// import 'package:ziyaproject/views/login&signup pages/loginscreen.dart';
// import 'package:ziyaproject/views/login&signup pages/signupmain.dart';
// import 'package:ziyaproject/views/login&signup pages/forgot_pass.dart';
// import 'package:ziyaproject/views/login&signup pages/socialmedia confirm.dart';
// import 'package:ziyaproject/views/homescreen/home.dart';
// import 'package:ziyaproject/firebase_options.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   final isLoggedIn = await AuthService.getLoginFlag();
//   runApp(MyApp(isLoggedIn: isLoggedIn));
// }

// class MyApp extends StatelessWidget {
//   final bool isLoggedIn;
//   const MyApp({required this.isLoggedIn, Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Ziya Project',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: EntryRouter(isLoggedIn: isLoggedIn),
//       routes: {
//         '/login': (_) => LoginScreen(),
//         '/signup': (_) => SignupInitialPage(),
//         '/home': (_) => HomeScreen(),
//         '/forgot-password': (_) => ForgotPasswordPage(),
//       },
//     );
//   }
// }

// class EntryRouter extends StatelessWidget {
//   final bool isLoggedIn;
//   const EntryRouter({required this.isLoggedIn});

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<User?>(
//       stream: FirebaseAuth.instance.authStateChanges(),
//       builder: (_, snapshot) {
//         final user = snapshot.data;
//         if (!isLoggedIn || user == null) {
//           return LoginScreen();
//         }
//         return FutureBuilder<bool>(
//           future: AuthService.hasSeenSocialFollow(),
//           builder: (_, snap2) {
//             if (!snap2.hasData) {
//               return const Scaffold(
//                 body: Center(child: CircularProgressIndicator()),
//               );
//             }
//             if (!snap2.data!) {
             
//               return SocialFollowPage(userId: user.uid);
//             }
//             return HomeScreen(); 
//           },
//         );
//       },
//     );
//   }
// }













