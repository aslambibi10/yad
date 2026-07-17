import 'package:flutter/material.dart';

// kesi key ko secure banana ha tu agy underscore lkh lo _ that one--> private key
// User se input lene k liye Textfield Use hoty ha..!
// we can disply data on update time

//Usage--> style, boarder, icon, keyboard type set kar sakty ha, kahi py agr number
// ki zarorat ha tu numaric alpha numaric bhi ban sakty ha, can hide password as well
//can limit characters,

class TextfieldtotakeInputfromuser extends StatefulWidget {
  const TextfieldtotakeInputfromuser({super.key});

  @override
  State<TextfieldtotakeInputfromuser> createState() => _TextfieldtotakeInputfromuserState();
}

class _TextfieldtotakeInputfromuserState extends State<TextfieldtotakeInputfromuser> {

  bool ste = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      appBar: AppBar(title: Text('Text Field'),
      centerTitle: true,),


      body: Padding(
        padding: const EdgeInsets.all(8.0),

        child: ListView(
          children: [

            TextField(
              decoration: InputDecoration(
                hintText: 'Full Name :',
                prefixIcon: Icon(Icons.person),

              ),
            ),
            SizedBox(height: 16,),
            TextField(
              decoration: InputDecoration(
                hintText: 'Father Name :',
                prefixIcon: Icon(Icons.family_restroom),
                suffixIcon: Icon(Icons.star),

              ),
            ),
            SizedBox(height: 16,),



            TextField(

              style: TextStyle(backgroundColor: Colors.red,
              fontSize: 24, color: Colors.white),
              keyboardType: TextInputType.phone,
              maxLength: 11,

              decoration: InputDecoration(
                hintText: 'Phone Number :',

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                prefix: Icon(Icons.phone, color: Colors.green,),


              ),
            ),

            SizedBox(height: 16,),
            TextField(
              obscureText: ste, // password hide karny k liye use hota ha
              obscuringCharacter: '*',
              decoration: InputDecoration(
                hintText: 'Password :',
                prefixIcon: Icon( Icons.lock),
                suffixIcon: IconButton(
                    onPressed: (){
                      setState(() {
                        ste =! ste;
                      },);
                    },
                    icon: Icon(
                       ste? Icons.visibility: Icons.visibility_off
                    ),

                ),

              ),
            ),

          ],

        ),
      ),
    );
  }
}
