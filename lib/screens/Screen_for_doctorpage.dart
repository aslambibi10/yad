import 'package:flutter/material.dart';
// yh screen is liye banayi ha k doctor screen me jb doctor details py cick karty ty tu
// hr ek k liye alag se screen banan parhta more detils show karny k liye
// is chz ko easy banay bas ek screen pr sab ko ly aye
// matlb jes py click hoga just ussi k details show hongy is page k zarye
//lecture 50
import '../models/doc_class.dart';

class ScreenForDoctorpage extends StatelessWidget {
  final Doctor daktaran ;
  const ScreenForDoctorpage({super.key, required this.daktaran});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Doctor Detail'),
      ),
      body: Column(
        children: [
          Image.asset(daktaran.photo),
          Text(daktaran.name),
          Text(daktaran.fee),
          Text(daktaran.spe),

        ],
      ),
    );
  }
}
