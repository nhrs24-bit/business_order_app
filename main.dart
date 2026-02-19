
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(OrderManagerApp());
}

class OrderManagerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Order Manager',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}
