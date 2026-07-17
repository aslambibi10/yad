import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
// spin kett
// confetti
// toast
// ${widget.variable}--> tab jb dosry class ka pass karna ho uper ka nechy class mn
class SwitchlearningScreen extends StatefulWidget {
  final String pass ;
  const SwitchlearningScreen({super.key, required this.pass});

  @override
  State<SwitchlearningScreen> createState() => _SwitchlearningScreenState();
}

class _SwitchlearningScreenState extends State<SwitchlearningScreen> {

  bool swh = false;
  String mesg= 'off';
 @override
  void initState() {
   readStoredValue();
    super.initState();
  }
  readStoredValue() async {
   SharedPreferencesAsync asyncprefs = SharedPreferencesAsync();
   swh = await asyncprefs.getBool('hi')?? true;
   setState(() {

   });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: swh ? Colors.white10 : Colors.black,
      appBar: AppBar(
        title: Text('Switch (on / Off ) ${widget.pass}'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.tealAccent,
        centerTitle: true,
      ),

      body: Column(
        children: [
          ElevatedButton.icon(
            onPressed: (){
              setState(() {});
            },
            label: Text(mesg),
            icon: Switch( value: swh, onChanged: (checked) async {

              final SharedPreferencesAsync asyncprefs = SharedPreferencesAsync();
              swh = checked;
              await asyncprefs.setBool('hi', swh);

              setState(() {
                swh = checked;
                    if (swh == true ){
                      mesg = "On";
                    }else{
                      mesg = 'Off';
                    }
                  });
                  Fluttertoast.showToast(
                    backgroundColor: Colors.tealAccent,
                      msg: mesg,
                      gravity: ToastGravity.CENTER,
                   // webBgColor: Colors.blueGrey,
                  );
                }
            ),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                //mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    spacing: 7,
                    children: [
                      Text('Wifi'),
                      Icon(Icons.wifi),
                    ],
                  ),
                  Spacer(),
                  Switch(value: true, onChanged: (chkd)  async {
                    // save the bulb status




                    setState(() {
                      //swh == chkd;
                    });


                  })
                ],
              ),
            ),
          ),


          ElevatedButton(onPressed: (){
            Fluttertoast.showToast(
                msg: mesg,
                backgroundColor: Colors.blueGrey[50],
              fontSize: 30,
            );

          }, child: const Text('show message'),),
        ],
      ),

    );
  }
}
