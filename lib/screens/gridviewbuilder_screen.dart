import 'package:flutter/material.dart';

import '../data_store/data.dart';
// Children ka pata nahi hota
class GridviewbuilderScreen extends StatelessWidget {
  const GridviewbuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 5,
          children: [
            Text('Grid View Builder'),
            Icon(Icons.alarm),
          ],

        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),

      body: GridView.builder(

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            crossAxisSpacing: 5,
            mainAxisSpacing: 5,


          ),
          itemCount: doctors.length,
          itemBuilder: (BuildContext context, int index ){
            return Container(
              //color: Colors.blueGrey,
                //child: FlutterLogo(),
              child: Card(color: Colors.blueGrey,),

            );
          },// on demand-> screen py jo grid nazr ayega usko recycle karega


      ),
    );
  }
}
