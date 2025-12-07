import 'package:currency_converter/currency_converterApp_homePage.dart';
import 'package:currency_converter/currency_converterapp_homepage_cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build (BuildContext context) {
      return MaterialApp(
        home: HomePagee()
      );
  }
}

class MyCupertinoApp extends StatelessWidget {
  const MyCupertinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      home: CupertinoOne()
    );
  }
}