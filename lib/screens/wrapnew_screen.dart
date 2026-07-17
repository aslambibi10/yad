import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class WrapnewScreen extends StatefulWidget {
  const WrapnewScreen({super.key});

  @override
  State<WrapnewScreen> createState() => _WrapnewScreenState();
}

class _WrapnewScreenState extends State<WrapnewScreen> {
  String result = "Fullname";
  //TextEditingController firstC = TextEditingController();
  //TextEditingController lastC = TextEditingController();// we can write it as below
  var firstC = TextEditingController();// isko first name waly me dhalo
  var lastC = TextEditingController();// isko last waly me
  FocusNode myFocusNode = FocusNode();// mouse k liye
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculator'),
      ),
      body: Column(
       children: [
         TextField(
           controller: firstC,
           focusNode: myFocusNode,

           decoration: InputDecoration(
               hintText: 'First Number :',

               border: OutlineInputBorder(
                 borderRadius: BorderRadius.circular(13),

               )
           ),
         ),

         Gap(20),// manage main axis

         TextField(
           controller: lastC,
           decoration: InputDecoration(
               hintText: 'second Number :',

               border: OutlineInputBorder(
                 borderRadius: BorderRadius.circular(13),

               )
           ),
         ),
         Gap(20),

         Wrap(

             spacing: 30,
             children: [
               ElevatedButton(onPressed: (){
                 firstC.clear();
                 lastC.clear();
                 setState(() {
                   result = '';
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
                   result = (int.parse(firstname)+ int.parse(lastname)).toString(); // for spacing=> string interpolation
                 });

               }, child: const Text('+'),),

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
                   result = (int.parse(firstname)- int.parse(lastname)).toString(); // for spacing=> string interpolation
                 });

               }, child: const Text('-'),),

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
                   result = (int.parse(firstname)* int.parse(lastname)).toString(); // for spacing=> string interpolation
                 });

               }, child: const Text('*'),),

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
                   result = (int.parse(firstname)/ int.parse(lastname)).toString(); // for spacing=> string interpolation
                 });

               }, child: const Text('/'),),
             ],

           ),

         Gap(20),
         Text('Result : $result'),

       ],

      ),
    );
  }
}
