import 'package:flutter/material.dart';

class ListViewBuilderScreen extends StatelessWidget {
  const ListViewBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var shoppinglist =[
      'lipstake',
      'makeup',
      'jewellery',
      'nickles',
    ];


    return Scaffold(
      appBar: AppBar(
        title: const Text('ListView.Builder'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(// to resolve memory issue..> aysa data jes ka hame pata na ho k
        // iska size ketna ha tu ham listview.builder use karengy
        // Builder ek constructor hota ha named constructor


        //itemCount: 10,
        itemCount: shoppinglist.length,
          //itemBuilder is a function that will return widget..it is a function
          itemBuilder:(BuildContext context, int index){
           // return Text(index.toString(), style: TextStyle(fontSize: 22),);
            return Card(// card li width or hight nahi hoti
              child: ListTile(
                leading: CircleAvatar( child: Text(index.toString(), selectionColor: Colors.grey,),
                ),
                title: Text(shoppinglist[index]),
                subtitle: Text('Great it is to fast'),
                trailing: Icon(Icons.pending, color: Colors.green,),
              ),
            );
          }
      ),
    );
  }
}
