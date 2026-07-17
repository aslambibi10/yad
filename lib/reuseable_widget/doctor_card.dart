// yh flutter me phly se nahi ha isko ham ny banaya ha takh ham isko use kar
// saky bad me is liye isko khty ha custom
// custom widget

import 'package:flutter/material.dart';
import 'package:my_project_gonna_started/models/doc_class.dart';

class DoctorCard extends StatelessWidget {
  final Doctor doctor;
  final int index;// index dosry screen me already define ha that is item count
  const DoctorCard({super.key, required this.doctor, required this.index  });


  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue[50],
       //color: index % 2 == 0 ? Colors.yellow[200] : Colors.blue[50],// yh ek coloumn ko
      // //ek rang dosry ko dosra deta ha
      // if you have colours list then you can write like this
      //color: colorList[index],//...> phly se colors define hony chahye.. jayse doctor list define ha
       // color: colorList[index],
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          spacing: 20,// text aur profile pic door karny k liye lkha ha
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.grey,// gool circle ka rang ha background
              backgroundImage: AssetImage(doctor.photo), // yh pic display karega
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [//yahan py doctors detail show kara rahy haq

                // Text(doctors[index].name, style: TextStyle(fontSize: 12),),
                // Text(doctors[index].spe,style: TextStyle(fontSize: 9), ),
                // Text(doctors[index].fee,style: TextStyle(fontSize: 7),),
                // yahan py hme bar bar lkhna parh raha ha docter [index]
                // is ko hatany k liye ham retuen card k uper lekhngy
                // Doctor doctor = doctors[index]; see below

                Text(doctor.name, style: TextStyle(fontSize: 12),),
                Text(doctor.spe,style: TextStyle(fontSize: 9), ),
                Text(doctor.fee,style: TextStyle(fontSize: 7),),

              ],
            ),
            Icon(Icons.arrow_forward),
          ],
        ),
      ),
    );

  }
}
