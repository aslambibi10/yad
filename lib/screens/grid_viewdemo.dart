

 import 'package:flutter/material.dart';
// Children ka pata hota ha
class GridViewdemo extends StatelessWidget {
   const GridViewdemo({super.key});

   @override
   Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(
         backgroundColor: Colors.teal,
         foregroundColor: Colors.white,
         //title:Icon(Icons.invert_colors_off,) ,// is icon ko ap wrap b kar sakty ha
         title:Row(
           mainAxisAlignment: MainAxisAlignment.center,
           spacing: 5,
           children: [

             Text('Grid view' ),
             Icon(Icons.invert_colors_off,),
             // SizedBox(width: 10,),
             Icon(Icons.grid_3x3)

           ],
         ),
         centerTitle: true,

       ),
       // Grid View --> have column and rows>> have main axis(vertical) just like Column
       // cross axis--> by default horizontal.. k bare mn batana hoga k apko ketny chahye 4 ya 5 etc eg look it app screen of mobile
       //body: GridView(gridDelegate: gridDelegate),
       // ek fixed cross axis ha ek
       body: GridView(
        //scrollDirection: Axis.horizontal,// ulta karny k bad chezein bhi ulti ho jayegi

          //agar ham dynamic view chahengy apni arzi ka tu yh use nahi karengy yani fixed nahi use karna nechy example dekho


       //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(//yh fixed ha tu yh itny hi rahengy rotation me bhi
       //         crossAxisCount: 3,
       //       crossAxisSpacing: 7, // space k liye zahir ha--> dye bye
       //       mainAxisSpacing: 7, // uper nechy space
       //
       //     ),
       //
       // children: [
       //   Container( color: Colors.amberAccent,),
       //   Container( color: Colors.green,),
       //   Container( color: Colors.pink,),
       //   FlutterLogo(),
       //   Container( color: Colors.red,),
       //   Container( color: Colors.amber,),
       //   CircleAvatar(),
       //   Container( color: Colors.blueGrey,),
       //   Container( color: Colors.amber,),
       //   Container( color: Colors.teal,),
       //   Text('data'),
       //   Container( color: Colors.amber,),
       //   Container( color: Colors.amberAccent,),
       //   Container( color: Colors.green,),
       //   Container( color: Colors.pink,),
       //   Container( color: Colors.red,),
       //   Container( color: Colors.amber,),
       //   Container( color: Colors.blueGrey,),
       //   Container( color: Colors.amber,),
       //   Container( color: Colors.teal,),
       //   Container( color: Colors.amber,),
       // ],

         //  for dynamic design use
         gridDelegate:SliverGridDelegateWithMaxCrossAxisExtent (//yh fixed ha tu yh itny hi rahengy rotation me bhi
           maxCrossAxisExtent: 100,
           crossAxisSpacing: 7, // space k liye zahir ha--> dye bye
           mainAxisSpacing: 7, // uper nechy space
           mainAxisExtent: 300,//highet--> isko hight de sakty ha but width nahi qk yh khud adjust karta ha
         ),

         children: [
           Container( color: Colors.amberAccent,),
           Container( color: Colors.green,),
           Container( color: Colors.pink,),
           FlutterLogo(),
           Container( color: Colors.red,),
           Container( color: Colors.amber,),
           CircleAvatar(),
           Container( color: Colors.blueGrey,),
           Container( color: Colors.amber,),
           Container( color: Colors.teal,),
           Text('data'),
           Container( color: Colors.amber,),
           Container( color: Colors.amberAccent,),
           Container( color: Colors.green,),
           Container( color: Colors.pink,),
           Container( color: Colors.red,),
           Container( color: Colors.amber,),
           Container( color: Colors.blueGrey,),
           Container( color: Colors.amber,),
           Container( color: Colors.teal,),
           Container( color: Colors.amber,),
         ],
       ),
     );
   }
 }
