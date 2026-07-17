


import 'package:flutter/material.dart';// this lib for StatelessWidget class--> it is mandatory in dart to access stateless builtin class
// statelessWidget--> design with no run time changes---> what you design will be displayed on screen. user cannot change it
class FirstScreen extends StatelessWidget {// yh jo hm screen bana rhy h is me run time changes nhi hongy
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {// screen py jo nazr ayega vo is function ka kam ha
    // jo hm is widget se disply karna chahty h tu usko ham return karengy jo screen py nazar aa jayega
    //return const Placeholder();
    //return Text('Welcome To the World!');// Build Function me ap jo value return karogy wahi value apko screen py nazr ayegi

    ///Container pure screen k liye use hota ha isko hm -->isko use karty hoye ham app bar nevigation etc place nahi kr sakty is liye ham iska use nai karengy
    ///puri screen ko handel karny k liye hamare pass ek aur widget ha-->Scaffold
    // return Container(
    //   color: Colors.pinkAccent,
    //
    // );// yh bhi ek widgt h
    /// the benefit of using Scaffold is-->k ham isme mazeed widget ly sakty ha for example AppBar,
    /// is ki ek property hoti ha--> body: --> isme mazeed widget hoty ha like drawer:, bottomNavigation
    /// is trah ki chezein ' Scaffold ' provide karta ha
    return Scaffold(
     // backgroundColor: Colors.pinkAccent,
      appBar: AppBar(
        title: Text('30 July 2026'),// title widget mang raha ha
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
        foregroundColor: Colors.white,
      ),
      
      body: SingleChildScrollView(
        child: Text('Welcome to thw world new born baby:Welcome to thw world new born baby:Welcome to thw world new born baby:Welcome to thw world new born baby:vvvWelcome to thw world new born baby: ',
         // maxLines: 1,
          //overflow: TextOverflow.ellipsis,
          //textAlign: TextAlign.end,
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.0,
            fontWeight: FontWeight.w600,
            wordSpacing: 10,
           // backgroundColor: Colors.white12,
          ),
        
        ),
      ),

      ///placeholder means abhi ham design banayengy
     // body: Placeholder(

     // ),
    );
  }
}
