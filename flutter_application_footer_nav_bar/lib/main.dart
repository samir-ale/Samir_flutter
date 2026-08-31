import 'package:flutter/material.dart';
import 'package:flutter_application_footer_nav_bar/audio_page.dart';
import 'package:flutter_application_footer_nav_bar/clock_page.dart';
import 'package:flutter_application_footer_nav_bar/compass_page.dart';
import 'package:flutter_application_footer_nav_bar/read_page.dart';

void main()=> runApp(MyApp());

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MainPage(),
      );
  }
}

class MainPage extends StatefulWidget{
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage>{

  //declare local variables
  int _currentIndex = 0;

  //declare local list of items

  final List<Widget> _pages = [
    ClockPage(),
    CompassPage(),
    ReadPage(),
    AudioPage(),
    

  ];

    @override
    Widget build(BuildContext context) {
      return Scaffold(body: IndexedStack(index: _currentIndex, children: _pages,),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.access_time), label: 'Clock'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Compass'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Read'),
          BottomNavigationBarItem(icon: Icon(Icons.headset), label: 'Audio'),
        ],


      ),
      ) ;
    }
  }

