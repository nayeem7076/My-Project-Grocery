import 'package:flutter/material.dart';
import 'package:grocery/model/crad_model.dart';
//import 'package: grocery/intro_page.dart';
import 'package:grocery/splash_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(create:(context) =>CradModel() ,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    ),
    );
  }
} 