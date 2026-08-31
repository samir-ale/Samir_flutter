import 'package:flutter/material.dart';

class CompassPage extends StatefulWidget{
  const CompassPage({super.key});

  @override
  State<CompassPage> createState() => _CompassPageState();
}

class _CompassPageState extends State<CompassPage>{

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Compass Page - East, West, North, South'));
  }

}