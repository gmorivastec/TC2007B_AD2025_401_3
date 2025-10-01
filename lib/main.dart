import 'package:flutter/material.dart';
import 'classes/example.dart';

void main() {
  // we have a main method here! 
  // that we can mess with!
  runApp(const MainApp());
}

// the main building block in flutter is called
// WIDGET!

// conceptually VERY similar to a component in React
// widgets can be aggregated - we create a complex widget based on 
// simpler ones

// widgets are defined in classes
// it is REQUIRED that a widget class extends from a widget type

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: StatelessExampleWidget()
    );
  }
}
