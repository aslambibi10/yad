import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';

class ColorchangeScreen extends StatefulWidget {
  const ColorchangeScreen({super.key});

  @override
  State<ColorchangeScreen> createState() => _ColorchangeScreenState();
}

class _ColorchangeScreenState extends State<ColorchangeScreen> {
  //initial state
  Color bgColor = Colors.tealAccent;
  Random random = Random();

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: Colors.tealAccent[50],
      appBar: AppBar(
        title: Text('Page'),
        backgroundColor:bgColor,
        foregroundColor: Colors.tealAccent,
      ),


      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [

          ElevatedButton.icon(
            onPressed: (){
              setState(() {
                bgColor = Colors.red;
              });
            },
            label: Text('Red'),
           icon: Icon(Icons.login),
          ),
          ElevatedButton.icon(
            onPressed: (){
             setState(() {
               bgColor = Colors.blue;
             });
            },
            label: Text('Blue'),
            icon: Icon(Icons.password),
          ),
          ElevatedButton.icon(
            onPressed: (){
              setState(() {
                bgColor = Colors.green;
              });
            },
            label: Text('Green'),
            icon: Icon(Icons.signal_cellular_nodata_outlined),
          ),
          ElevatedButton.icon(
            onPressed: (){
              setState(() {
                int red = random.nextInt(255);
                int green = random.nextInt(255);
                int blue = random.nextInt(255);
                //bgColor = Color.fromARGB(255, red, green, blue);
                bgColor = Color(0xffff0000);
              });
            },
            label: Text('Random'),
            icon: Icon(Icons.signal_cellular_nodata_outlined),
          ),
        ],
      ),
    );
  }
}
