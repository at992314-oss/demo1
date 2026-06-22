import 'package:flutter/material.dart';

class FingerHome extends StatefulWidget {
  const FingerHome({super.key});

  @override
  State<FingerHome> createState() => _FingerHomeState();
}

class _FingerHomeState extends State<FingerHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text('Home Page'),
          ),
          Padding(padding: EdgeInsetsGeometry.all(8),
          child: Center(
            child: Text('Successfully'),
          ),)
        ],
      ),
    );
  }
}
