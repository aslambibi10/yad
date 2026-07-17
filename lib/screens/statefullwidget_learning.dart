
import 'dart:math';

import 'package:flutter/material.dart';
/// statefull banany k liye stf type karna aur stateless k liye stl
/// yh widget change ho sakti ha
/// state-> app me jo data hota ha
/// lifecycle bhi samjhengy
/// state change--> data change
/// run time changes


class StatefullwidgetLearning extends StatefulWidget {
  const StatefullwidgetLearning({super.key});

  @override
  State<StatefullwidgetLearning> createState() => _StatefullwidgetLearningState();
}

class _StatefullwidgetLearningState extends State<StatefullwidgetLearning> {

  // initial state--> state variables.. matlb jo start me data nazar ayega


  String message = 'Hi';
  int randomNumber = 0;
  Random random = Random();

  @override
  Widget build(BuildContext context) {/// jo screen pr nazar ata ha vo is build ki waja se ata ha

    print('this program is gonna executing');
    print('**************************************');
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 5,
          children: [
            Text('State Full Widget Learning Screen'),
            Icon(Icons.share_arrival_time_sharp),
          ],

        ),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          Text(message),
          OutlinedButton.icon(onPressed: (){
            if (message == "Hi" ){
              message = "What Do You Want?";
            }else if (message== "What Do You Want?"){
              message = "Hi";
            }else{
              message = 'Hi';
            }
            //message = 'What Do You Want?';
            setState(() {// yh build ko call karega aur build user interface ko refresh karega

            });
          }, label: Text('Click here if you wanna change it')),


          OutlinedButton.icon(onPressed: (){

            setState(() {
              randomNumber = random.nextInt(100);
              //message = randomNumber.toString();// or
              message = '$randomNumber';

            });

          }, label: Text('Generate')),


        ],
      ),
    );
  }
}



