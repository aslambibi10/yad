import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New screen'),
        centerTitle: true,
        backgroundColor: Colors.cyan,
        foregroundColor: Colors.white,
        shadowColor: Colors.white10,
        titleTextStyle: TextStyle(
          wordSpacing: 0,
        ),
      ),
      body: Center(
        child: Container(/// widget k ander widget --->widget tree
          /// margin - vo container k outside hoga
         // margin: EdgeInsets.only(left: 10, top: 10),// side se door kiya ,aur top se thora nechy kiya
          ///padding - Container k inside hogi
          //padding: EdgeInsets.only(left: 10, top: 10),

          alignment: Alignment.center,// yh alignment child py apply hogi

          width: 100,
          height: 100,
          decoration: BoxDecoration
            (
            //color: Colors.brown,
            borderRadius: BorderRadius.circular(50),
              
              /// colours add karny k liye def def color gradient use hota h inside Box decoration brackets
              gradient: LinearGradient(colors: [
                Colors.pinkAccent,
                Colors.blue,
              ], /// agar color alignment change karni ha tu is trah karo
                begin: Alignment.topCenter ,
                end: Alignment.bottomCenter,
              ),
            ),

          child: Text('News', style: TextStyle(/*color: Colors.white*/)),

        ),
      ),

    );
  }
}
