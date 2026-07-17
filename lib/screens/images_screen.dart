import 'package:flutter/material.dart';

class ImagesScreen extends StatelessWidget {
  const ImagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(

        title: Text('Images'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 3,//yh childeren k uper lagani hoti ha
          children: // yh list ha
          [
            Image
              (
                image: NetworkImage('https://tse3.mm.bing.net/th/id/OIP.4mFN-x3Ls0Va8yLke3dEagHaHa?rs=1&pid=ImgDetMain&o=7&rm=3'),
                width: 200,
                height: 200,
              ),
            //simple mathod working same as ^
            Image.network('https://tse3.mm.bing.net/th/id/OIP.4mFN-x3Ls0Va8yLke3dEagHaHa?rs=1&pid=ImgDetMain&o=7&rm=3',
            width: 200,
            height: 200,
            ),
            Image.asset('images/image.jpg',
              width: 200,
              height: 200,
            ),
            Icon(Icons.settings, size: 50, color: Colors.red,),
               CircleAvatar
               (
                radius: 100,
                backgroundColor: Colors.amber,
                backgroundImage:NetworkImage('https://tse3.mm.bing.net/th/id/OIP.4mFN-x3Ls0Va8yLke3dEagHaHa?rs=1&pid=ImgDetMain&o=7&rm=3') ,
               ),


        
          ],
        ),
      ),
    );
  }
}
