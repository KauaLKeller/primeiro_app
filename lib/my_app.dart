import 'package:flutter/material.dart';
import 'package:primeiro_app/home_page.dart';
import 'package:primeiro_app/main.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Home Page', subtitulo: 'aprendendo flutter',),
    );
  }
}