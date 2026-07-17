 import 'package:flutter/material.dart';
import 'package:my_project_gonna_started/screens/botn.dart';

class CrossAxis extends StatelessWidget {
  const CrossAxis({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: const Text('We will learn here Cross Axis alignment Plus Stack widget ang Positioned widget ' ,  )),

        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        // scrollDirection: Axis.horizontal,
        child: Column(
          spacing: 2,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,//cross main ka opposite hota ha
          children: [

            Container( width: double.infinity,height: 200,color: Colors.blueGrey, child: Center(child: Container(width: 50, height: 50, color: Colors.pinkAccent,)), ),
            Container( width: 100,height: 200,color: Colors.blueGrey, child: Center(child: Container(width: 50, height: 50, color: Colors.black,)), ),
            Container( width: 100,height: 200, color: Colors.blueGrey, child: Center(child: Container(width: 50, height: 50, color: Colors.blue,)), ),
          ],
        ),
      ),
    );
  }
}
