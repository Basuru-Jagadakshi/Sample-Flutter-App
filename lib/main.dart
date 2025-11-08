import 'package:flutter/material.dart';
import 'package:test_app/screens/all_products.dart';
import 'package:test_app/widgets/navigation_drawer.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return MaterialApp(
    //   debugShowCheckedModeBanner: false,
    //   home: AllProducts(),
    // );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        backgroundColor: Colors.blue,
      ),
      drawer: const AppNavigationDrawer (),
    ),
    );

    
  }
}
