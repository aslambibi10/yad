import 'package:flutter/material.dart';


class ScreenlistView extends StatelessWidget {
  const ScreenlistView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List View widget'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        centerTitle: true,
        
      ),
      //body: Column(//with column you need to add SingleChildScrollView bcz it is not by default scrollable so
      // when we add ListView it become by default scrollable no need extra widget raping use Listview instead of column and singlechi...


        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView( // simple list view ham tab use karty ha jb hame malum ho k ketny childern hongy. for example registration form..pre defined
            // then we use list view jb malum ho ...> agar hamein malum na ho tu ham 'listView builder' use karengy


          //spacing: 3,// list me yh property nai hoti
           ////by default it is vertical..> uper nechy...scroll
          children: [

            Container(
              color: Colors.brown[200],
              child: ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage( 'images/image.jpg'),),
                title: Text('Akbar khan', style: TextStyle(color:Colors.white),),
                subtitle: Text('Good boy', style: TextStyle(color: Colors.white),),
                trailing: Text('Yes'),
                onTap: (){

                },
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 0.5),
              color: Colors.brown[200],
              child: ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage( 'images/image.jpg'),),
                title: Text('Ahmed khan', style: TextStyle(color:Colors.black),),
                subtitle: Text('Good boy'),
                trailing: Text('Yes'),
                onTap: (){

                },
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 0.5),
              color: Colors.brown[200],
              child: ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage( 'images/image.jpg'),),
                title: Text('Mohsin Khan', style: TextStyle(color:Colors.black),),
                subtitle: Text('Good boy'),
                trailing: Text('Yes'),
                onTap: (){

                },
              ),
            ),
            Container(

              margin: EdgeInsets.only(top: 0.5),
              color: Colors.brown[200],
              child: ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage( 'images/image.jpg'),),
                title: Text('Aslam', style: TextStyle(color:Colors.black),),
                subtitle: Text('Good girl'),
                trailing: Text('Yes'),
                onTap: (){

                },
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(vertical: 0.5, horizontal: 0.5),
              color: Colors.brown[200],
              child: ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage( 'images/image.jpg'),),
                title: Text('Akbar khan', style: TextStyle(color:Colors.white),),
                subtitle: Text('Good boy', style: TextStyle(color: Colors.white),),
                trailing: Text('Yes'),
                onTap: (){

                },
              ),
            ),
            Card(
              elevation: 100,
              margin: EdgeInsets.symmetric(vertical: 0.5, horizontal: 0.5),
              color: Colors.brown[200],
              child: ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage( 'images/image.jpg'),),
                title: Text('Ahmed khan', style: TextStyle(color:Colors.black),),
                subtitle: Text('Good boy'),
                trailing: Text('Yes'),
                onTap: (){

                },
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(vertical: 0.5, horizontal: 0.5),
              color: Colors.brown[200],
              child: ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage( 'images/image.jpg'),),
                title: Text('Mohsin Khan', style: TextStyle(color:Colors.black),),
                subtitle: Text('Good boy'),
                trailing: Text('Yes'),
                onTap: (){

                },
              ),
            ),
            Card(
              margin: EdgeInsets.symmetric(vertical: 0.5, horizontal: 0.5),
              color: Colors.brown[200],
              child: ListTile(
                leading: CircleAvatar(backgroundImage: AssetImage( 'images/image.jpg'),),
                title: Text('Aslam', style: TextStyle(color:Colors.black),),
                subtitle: Text('Good girl'),
                trailing: Text('Yes'),
                onTap: (){

                },
              ),
            ),


            // isko is liye commnt kia qk yh samjhny k liye ta ab kuch aur samjhna ha tu vo isky uper lkhongi
            // Container(width: 100,height: 100, color: Colors.black54,
            // child: Image(image:AssetImage( 'images/image.jpg')),
            // ),
            // Container(width: 100,height: 100, color: Colors.black54,
            //   child: Image(image:AssetImage( 'images/image.jpg')),
            // ),
            // Container(width: 100,height: 100, color: Colors.black54,
            //   child: Image(image:AssetImage( 'images/image.jpg')),),
            // Container(width: 100,height: 100, color: Colors.black54,
            //   child: Image(image:AssetImage( 'images/image.jpg')),
            // ),
            // Container(width: 100,height: 100, color: Colors.black54,
            //   child: Image(image:AssetImage( 'images/image.jpg')),
            // ),
            // Container(width: 100,height: 100, color: Colors.black54,
            //   child: Image(image:AssetImage( 'images/image.jpg')),),
            // Container(width: 100,height: 100, color: Colors.black54,
            //   child: Image(image:AssetImage( 'images/image.jpg')),
            // ),
            // Container(width: 100,height: 100, color: Colors.black54,
            //   child: Image(image:AssetImage( 'images/image.jpg')),
            // ),
            // Container(width: 100,height: 100, color: Colors.black54,
            //   child: Image(image:AssetImage( 'images/image.jpg')),),
          ],
                ),
        ),
    );
  }
}
