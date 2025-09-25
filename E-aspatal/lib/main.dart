// import 'package:flutter/material.dart';
// import 'config/supabase_config.dart';  // Import the config file

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await SupabaseConfig.initialize();  // Initialize Supabase here
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'e-Aspatal',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const Scaffold(
//         body: Center(child: Text('Supabase Connected!')),  // Temporary home screen
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'config/supabase_config.dart';
import 'screens/home_screen.dart';  // We'll create this

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'e-Aspatal',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),  // Basic home screen
    );
  }
}