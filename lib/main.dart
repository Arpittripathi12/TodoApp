import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_app/homepage.dart';
import 'package:to_do_app/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context)=>TaskProvider()),
      ],
      child: MaterialApp(
        theme: ThemeData(
          primaryColor: Colors.blue,
        ),
        home: Homepage(),
      ),
    );
  }
}