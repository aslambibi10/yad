import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

//agar app me koyi login ho jata ha to vo login hi rehta ha
// vo Q login rehta ha? qk uska data save hota ha... due to data persistence with
// shared preferences--> local storage use hoga isme

// important
class SharedpreferencesScreen extends StatefulWidget {
  const SharedpreferencesScreen({super.key});

  @override
  State<SharedpreferencesScreen> createState() => _SharedpreferencesScreenState();
}

class _SharedpreferencesScreenState extends State<SharedpreferencesScreen> {
  int countt = 1;

// one time run hoga
  @override      /// is me jo data ham write karngy vo read hoga
  void initState() {
   readStoredValue();
    super.initState();
  }
        // this a function that i build. yh serf ek bar call hoga uper initstate se
        //..> first time py execute hoga
  readStoredValue() async{
    final SharedPreferencesAsync asyncprefs = SharedPreferencesAsync();
   countt = await asyncprefs.getInt('key')?? 0;
   setState(() {

   });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Data store with Shared preferences'),
        backgroundColor: Colors.white10,
        foregroundColor: Colors.black,
        
      ),
      //this is a button

      floatingActionButton: FloatingActionButton(onPressed: (){
        // save count value in shared preferences
        final SharedPreferencesAsync asyncPrefs = SharedPreferencesAsync();
        countt ++;//count ++ hoga
        asyncPrefs.setInt('key', countt);// isme save hoga
        setState(() {

        });

      },
      child: Icon(Icons.add),
      ),
      body: Center(
        child: Text(countt.toString(), style: TextStyle(fontSize: 100),),

      ),
    );
  }
}
