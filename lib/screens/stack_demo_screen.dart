import 'package:flutter/material.dart';

class StackDemoScreen extends StatelessWidget {
  const StackDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: const Text('Stack Method'),
        foregroundColor: Colors.white,
        centerTitle: true,

      ),
      body: Stack(//first in last out
        alignment: Alignment.center,
        clipBehavior: Clip.none,// is se jab ham -10 bottom karengy tu yh adha ghyeb ho jayega is ko lagany k bad ghyeb nahi hoga

        children: [

          Container(width: 400,height: 400,color: Colors.green ,),//first in last out
          Container(width: 300,height: 300,color: Colors.yellowAccent,
            alignment: Alignment.center,
            child: Text('Alhamdulillah',),

          ),
          Opacity(
              opacity:0.1,
              child: Container(width: 100,height: 100,color: Colors.black,)
          ),// agar isko bara karogy tu uper k do container nazr nahi ayengy

          Positioned
            (// agar tum chahty ho k ek dosry k uper container na aye balkh tumhari marzi se ye
              bottom: 10,
              left: 150,
              child: Container(width: 100,height: 100,color: Colors.blue ,)
            )
        ],
      ),
    );
  }
}
