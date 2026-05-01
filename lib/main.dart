// import 'package:flutter/material.dart';
// import 'package:peachdetectionapp/pages/singup.dart';
// import 'pages/dashborad.dart';
// import 'pages/loginpage.dart';

// void main() {
//   runApp(const MyApp());
// }
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false ,
//       title: 'PEACH DISEASE DETECTION',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       initialRoute: '/dashborad',
//        routes: { 
//       '/': (context) => const Loginpage(), //here is login page
//       '/dashborad': (context) => const DashboardScreen(),
//       '/signup': (context) => const Signup(),
//       },
//     );
   
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Add this import
import 'package:peachdetectionapp/pages/singup.dart';
import 'pages/dashborad.dart';
import 'pages/loginpage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Ensure native channels are initialized
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PEACH DISEASE DETECTION',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/dashboard',  // Fixed typo (was '/dashborad')
      routes: {
        '/': (context) => const Loginpage(),
        '/dashboard': (context) => const DashboardScreen(),  // Fixed typo
        '/signup': (context) => const Signup(),
      },
    );
  }
}