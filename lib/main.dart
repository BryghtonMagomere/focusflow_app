import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'home_screen.dart';
import 'program_list_screen.dart';
import 'program_details_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FocusFlow',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginScreen(),
        '/home': (context) => HomeScreen(),
        '/programs': (context) => ProgramListScreen(),
        '/program-details': (context) => ProgramDetailsScreen(),
      },
    );
  }
}