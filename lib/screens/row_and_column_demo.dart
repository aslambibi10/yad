
import 'package:flutter/material.dart';

class RowAndColumnDemo extends StatelessWidget {
  const RowAndColumnDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('3rd Screen: Row and Column...'),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
      /// by nature row or column are not scrollable--> for making them scrollable use--> SingleChildScrollView--> you can use this with lengthy text as well
      // body: SingleChildScrollView(//this is not workable for Row scrolling --> make it workable for row use--> scrollDirection: Axis.Horizontal
      //   //scrollDirection: Axis.horizontal,
      //   child: Column(
      //     //mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       Expanded(child: Container(width: 50, height: 50, color: Colors.pinkAccent,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),)),
      //       Expanded(child: Container(width: 50, height: 50, color: Colors.black54,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),)),
      //       Expanded(child: Container(width: 50, height: 50, color: Colors.amber,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),)),
      //       Expanded(child: Container(width: 50, height: 50, color: Colors.pinkAccent,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),)),
      //       Text('sun 3 may 4:25', style: TextStyle(fontSize: 22),),
      //       // Container(width: 50, height: 50, color: Colors.pinkAccent,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),),
      //       // Container(width: 50, height: 50, color: Colors.black54,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),),
      //       // Container(width: 50, height: 50, color: Colors.amber,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),),
      //       // Container(width: 50, height: 50, color: Colors.pinkAccent,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),),
      //       // Text('sun 3 may 4:25', style: TextStyle(fontSize: 22),),
      //       // Container(width: 50, height: 50, color: Colors.pinkAccent,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),),
      //       // Container(width: 50, height: 50, color: Colors.black54,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),),
      //       // Container(width: 50, height: 50, color: Colors.amber,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),),
      //       // Container(width: 50, height: 50, color: Colors.pinkAccent,margin: EdgeInsets.only(left: 10, top: 10, bottom: 10, right: 10),),
      //       // Text('end', style: TextStyle(fontSize: 22),),
      //     ],
      //   ),
      //
      // ),
      body: Row(
        spacing: 10,
        children: [

          Expanded// it will expand that colour to the whole area
            (
              flex: 2,// size given to this container
              child: Container( color: Colors.pinkAccent,)),
          //SizedBox(height: 10,width: 10,),

          Expanded(
              flex: 6,
              child: Container( color: Colors.black54,)),
         // SizedBox(height: 10, width: 10,),
          Expanded(
              flex: 1,
              child: Container( color: Colors.amber,)),
         // SizedBox(height: 10, width: 10,),//darmiyan me space k liye--> spacing b same kam karta ha but is se acha ha ek bar hi children se bahir laga do same kam karega

          Expanded(
              flex: 9,
              child: Container( color: Colors.pinkAccent,)),

        ]
      ),
    );
  }
}
