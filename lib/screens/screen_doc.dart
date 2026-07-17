import 'package:flutter/material.dart';
import 'package:my_project_gonna_started/reuseable_widget/doctor_card.dart';
import 'package:my_project_gonna_started/screens/Screen_for_doctorpage.dart';

import '../data_store/data.dart';
import '../models/doc_class.dart';



class ScreenDoc extends StatelessWidget {
  const ScreenDoc({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Doctors Info...'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder//because we don't know about data how much data?
          (
            itemCount: doctors.length,//important
            itemBuilder:(BuildContext context, int index){

              Doctor doctor = doctors[index];
              // custom widget..> doctor card return karna ha yahan jo hm ny phly idhr banaya lkn bad mn kahi aur b use
              // ho tu is liye ham ne isko yahan se hataya aur ek alag se usky liye file banayi

              return InkWell(
                  onTap: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context){
                      return ScreenForDoctorpage(daktaran: doctor,);
                    }));
                  },
                  child: DoctorCard(doctor: doctor, index: index,));// yh phlly clean nahi ta isko ham ny clean banaya ha
              // doctor card bana k jo custom widget ha

            } ,
          ),
      ),
    );
  }
}
// ListTile(
// leading: CircleAvatar(
// child: Text(index.toString()),
// ),
// title: Text('$doctors'),
// subtitle: Text('Great it is to fast'),
// trailing: Icon(Icons.pending, color: Colors.green,),
// ),