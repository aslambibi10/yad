

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class NamescreenConcatination extends StatefulWidget {
  const NamescreenConcatination({super.key});

  @override
  State<NamescreenConcatination> createState() => _NamescreenConcatinationState();
}

class _NamescreenConcatinationState extends State<NamescreenConcatination> {

  String fullName = "Fullname";
  //TextEditingController firstC = TextEditingController();
  //TextEditingController lastC = TextEditingController();// we can write it as below
  var firstC = TextEditingController();// isko first name waly me dhalo
  var lastC = TextEditingController();// isko last waly me
  FocusNode myFocusNode = FocusNode();// mouse k liye

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white60,
        title: Text('Name Concat Screen'),
        titleSpacing: 5,
        centerTitle: true,
      ),

      backgroundColor: Colors.white10,

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(// by default scrollable
          children: [

            TextField(
              controller: firstC,
              focusNode: myFocusNode,

              decoration: InputDecoration(
                hintText: 'First Name :',
                icon: Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),

                )
              ),
            ),

            Gap(20),// manage main axis

            TextField(
              controller: lastC,
              decoration: InputDecoration(
                  hintText: 'Last Name :',
                  icon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),

                  )
              ),
            ),
            Gap(20),

            Row(
              spacing: 30,
              children: [
                ElevatedButton(onPressed: (){
                  firstC.clear();
                  lastC.clear();
                  setState(() {
                    fullName = '';
                  });
                  myFocusNode.requestFocus();
                },
                  child: const Text('Clear'),



                ),

                ElevatedButton(onPressed: (){
                  // combine logic
                  // 1. get text from first name textfield --> isko get karny k liye
                  //textfield me ek property use hoti ha usko khty ha controller
                  //controller ko texteditingcontroller chahye--> yh uper declare hoga
                  String firstname = firstC.text;
                  // 2. get text from last name tf
                  String lastname = lastC.text;
                  // 3. concat

                  // 4. assign-> full name
                  setState(() {
                    // fullName = firstname + lastname;
                    fullName = '$firstname $lastname'; // for spacing=> string interpolation
                  });

                }, child: const Text('Combine'),),
              ],

            ),
            Gap(20),
            Text('full Name : $fullName'),


          ],
        ),
      ),
    );
  }
}
