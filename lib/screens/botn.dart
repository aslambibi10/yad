

import 'package:flutter/material.dart';
// Botton
// Elevated botton--> shadow wala obra sa
// Text botton --> text wala but click able
// outline botton iska ek border sa bana hota ha
// icons botton bhi hota ha
// custom botton
class Botn extends StatelessWidget {
  const Botn({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text('Botton learning'),
        centerTitle: true,

      ),
      bottomNavigationBar: BottomAppBar(

      ),
      body: SingleChildScrollView(
        child: Column(
           spacing: 10,
          //crossAxisAlignment: CrossAxisAlignment.stretch,// use hota ha automatically size widht deny k liye
        
          children: [
        
            ElevatedButton(// yh ek button ha shadow wala--> iski koyi width and height nahi hoti
            // height deny k liye SizeBox use hota ha jes se isko wrap karna parhta ha
        
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
                onPressed: (){
                  print('clicked');// jb click hoga ispy tu yh print karega
                  },
                child: Text('Botton'),// yh jo botton k uper lkha ha
        
              //yh b ek tarika ha style karne ka
              ///style: ButtonStyle(surfaceTintColor: WidgetStatePropertyAll(Colors.blue)),
            ),
        
        
            TextButton(
        
              // style: TextButton.styleFrom(  --> isme background color acha nahi lagta
              //   backgroundColor: Colors.red,
              //   foregroundColor: Colors.white,
              // ),
              onPressed: (){},
        
              child: Text(' Register Yourself Darling'),
        
            ),
        
            OutlinedButton(
        
              onPressed: (){},
              child: Text('Come In'),
            ),
            OutlinedButton(
        
              onPressed: (){},
              child: Text('Come In'),
            ),
            OutlinedButton(
        
              onPressed: (){},
              child: Text('Come In'),
            ),
        
            ElevatedButton.icon(
              onPressed: (){}, label: const Text('data'),
              icon: Icon(Icons.logout),
            ),
        
           IconButton(
             onPressed: (){},
             icon: Icon(Icons.signal_cellular_nodata_outlined),
           ),
            OutlinedButton(onPressed: (){
              Navigator.of(context).pop();
            }, child: const Text('go back')),
        
        
            // iski jaga ham inkwell bhi use kar sakty ha
            batan(
        
              title: 'Custom Button',widht: 200, batanonTap: (){
              print('acha');
            },),
            batan(title: 'wow', batanonTap: (){
              print('thk ha');
            },), //--> refactor-> extract/introduce-> Extract Flutter widget
            // is trah karky ham ny isko reusable code banay yani ab isko dobara lkhny ki zarorat nahi-> access through name

          ],
        ),
      ),
    );
  }
}

class batan extends StatelessWidget {

 final String title;
 final VoidCallback batanonTap;
 final double? widht;
 //constructor
  const batan({
    super.key,
    required this.title,
    required this.batanonTap,
    this.widht,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector( // this is most important in flutter -> is se ap kuch b tapable bana sakty ha
     onTap: batanonTap,
      onLongPress: (){},


      child: Container( // yh tapable nahi ha isko tap able banany k liye ek widget se wrap karna hoga

        alignment: Alignment.center,

        //width: widht == null ? 200 : widht,
        width: widht?? 200,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(colors: [Colors.blueGrey, Colors.white60]),
        ),
        child: Text(
          title,
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}
// isky bad ham parhengy DRY -> Don't Repeat Yourself--- yani ek code ko just ek bar lekho Don't repeat yourself
// the opposite WET we enjoy typing