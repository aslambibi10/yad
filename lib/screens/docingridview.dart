

 import 'package:flutter/material.dart';
///kuch anokha ban gaya
class Docingridview extends StatelessWidget {
   const Docingridview({super.key});

   @override
   Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(
         backgroundColor: Colors.teal,
         foregroundColor: Colors.red,
         title: Text('For Revision'),
         centerTitle: true,
       ),

       body: GridView(
         gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 200,
           mainAxisSpacing: 10

         ),


         children: [
           ListView.builder(// we dont know about size
             //scrollDirection: Axis.horizontal,
               itemCount:  10,
               itemBuilder: (BuildContext context, int index ){ // item builder use hot ha jo screen py show horahy ha un
                 // cards ko recycle karny k liye--> reuse hoty ha new cards nahi creat hoty--> card mean jo box ha na samjh jau


                 return  Card(     //Text(index.toString(), style: TextStyle(fontSize: 10),);

                     color: Colors.grey,
                     // card k size deny k liye size box use karo if you need==> return SizeBox=> hight etc
                     elevation: 10,// shadow--> isko apny app me use karo achaa
                     margin: EdgeInsets.all(10),
                     child: Padding( // is ki jaga ham spacing bhi use kar sakty ha
                       padding: const EdgeInsets.all(8.0),
                       child: Row(
                         children: [
                           // row childern ha
                           CircleAvatar
                             (child: Text(index.toString()),),// isme aur properties b haa
                           Padding(// yh pic aur text door karta ha
                             padding: const EdgeInsets.all(8.0),
                             child: Column // isme bh aur properties  haa  jo ham add kar sakty ha
                               (
                               crossAxisAlignment: CrossAxisAlignment.start,// yh jo text ha na yh gadwad ha isko ek line mn lany k liye
                               children: [
                                 Text('Mohsin '),],
                             ),
                           )
                         ],
                       ),
                     )



                 );
               }

           ),
           ListView.builder(// we dont know about size
             //scrollDirection: Axis.horizontal,
               itemCount:  10,
               itemBuilder: (BuildContext context, int index ){ // item builder use hot ha jo screen py show horahy ha un
                 // cards ko recycle karny k liye--> reuse hoty ha new cards nahi creat hoty--> card mean jo box ha na samjh jau


                 return  Card(     //Text(index.toString(), style: TextStyle(fontSize: 10),);

                     color: Colors.grey,
                     // card k size deny k liye size box use karo if you need==> return SizeBox=> hight etc
                     elevation: 10,// shadow--> isko apny app me use karo achaa
                     margin: EdgeInsets.all(10),
                     child: Padding( // is ki jaga ham spacing bhi use kar sakty ha
                       padding: const EdgeInsets.all(8.0),
                       child: Row(
                         children: [
                           // row childern ha
                           CircleAvatar
                             (child: Text(index.toString()),),// isme aur properties b haa
                           Padding(// yh pic aur text door karta ha
                             padding: const EdgeInsets.all(8.0),
                             child: Column // isme bh aur properties  haa  jo ham add kar sakty ha
                               (
                               crossAxisAlignment: CrossAxisAlignment.start,// yh jo text ha na yh gadwad ha isko ek line mn lany k liye
                               children: [
                                 Text('Mohsin '),],
                             ),
                           )
                         ],
                       ),
                     )



                 );
               }

           ),
           ListView.builder(// we dont know about size
             //scrollDirection: Axis.horizontal,
               itemCount:  10,
               itemBuilder: (BuildContext context, int index ){ // item builder use hot ha jo screen py show horahy ha un
                 // cards ko recycle karny k liye--> reuse hoty ha new cards nahi creat hoty--> card mean jo box ha na samjh jau


                 return  Card(     //Text(index.toString(), style: TextStyle(fontSize: 10),);

                     color: Colors.grey,
                     // card k size deny k liye size box use karo if you need==> return SizeBox=> hight etc
                     elevation: 10,// shadow--> isko apny app me use karo achaa
                     margin: EdgeInsets.all(10),
                     child: Padding( // is ki jaga ham spacing bhi use kar sakty ha
                       padding: const EdgeInsets.all(8.0),
                       child: Row(
                         children: [
                           // row childern ha
                           CircleAvatar
                             (child: Text(index.toString()),),// isme aur properties b haa
                           Padding(// yh pic aur text door karta ha
                             padding: const EdgeInsets.all(8.0),
                             child: Column // isme bh aur properties  haa  jo ham add kar sakty ha
                               (
                               crossAxisAlignment: CrossAxisAlignment.start,// yh jo text ha na yh gadwad ha isko ek line mn lany k liye
                               children: [
                                 Text('Mohsin '),],
                             ),
                           )
                         ],
                       ),
                     )



                 );
               }

           ),
         ],
       ),
     );
   }
 }
