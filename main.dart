import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // #1 Root Material app: sets app theme and first screen
      title: 'Week 1 - All 8 Widgets',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( // #2 Scaffold: provides basic app structure with appBar and body
      appBar: AppBar( // #3 AppBar: top bar displaying the title
        title: const Text('All Widgets'),
      ),
      body: Center( // #7 Center: centers its child widget horizontally and vertically
        child: Container( // #8 Container: box for padding, margin, and decoration
          padding: const EdgeInsets.all(20),
          child: Column( // #6 Column: arranges children vertically in a list
            children: [
              Row( // #5 Row: arranges children horizontally side by side
                children: const [
                  Icon(Icons.star),
                  SizedBox(width: 15),
                  Text('Flutter'), // #4 Text: displays the string 'Flutter' on screen
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}