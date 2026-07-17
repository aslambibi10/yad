import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:my_project_gonna_started/screens/botn.dart';
import 'package:my_project_gonna_started/screens/colorchange_screen.dart';
import 'package:my_project_gonna_started/screens/cross_axis.dart';
import 'package:my_project_gonna_started/screens/docingridview.dart';
import 'package:my_project_gonna_started/screens/first_screen.dart';
import 'package:my_project_gonna_started/screens/for_revision.dart';
import 'package:my_project_gonna_started/screens/grid_viewdemo.dart';
import 'package:my_project_gonna_started/screens/gridviewbuilder_screen.dart';
import 'package:my_project_gonna_started/screens/images_screen.dart';
import 'package:my_project_gonna_started/screens/list_view_builder_screen.dart';
import 'package:my_project_gonna_started/screens/namescreen_concatination.dart';
import 'package:my_project_gonna_started/screens/row_and_column_demo.dart';
import 'package:my_project_gonna_started/screens/screen_doc.dart';
import 'package:my_project_gonna_started/screens/screenlist_view.dart';
import 'package:my_project_gonna_started/screens/second_screen.dart';
import 'package:my_project_gonna_started/screens/sharedpreferences_screen.dart';
import 'package:my_project_gonna_started/screens/stack_demo_screen.dart';
import 'package:my_project_gonna_started/screens/statefullwidget_learning.dart';
import 'package:my_project_gonna_started/screens/switchlearning_screen.dart';
import 'package:my_project_gonna_started/screens/textfieldtotake_inputfromuser.dart';
import 'package:my_project_gonna_started/screens/welcome_screen.dart';
import 'package:my_project_gonna_started/screens/wrapnew_screen.dart';



//Navigation / routing
//ek screen se dosre screen me jany ko navigation kehty ha
//it works as stack--> first in last out-->FILO
// push--> add item on the top of stack
// pop-->remove item from the top of stack
// built in class --> navigator
// pushreplacement -> yh jb lagaia jaie tu us screen me enter hone k bad
// dosri screen py back nahi hoga --> ussi se appexit hoga

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {

  var tFc = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        centerTitle: true,
        backgroundColor: Colors.grey,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        children: [
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
              return Botn();
            }));
          }, child: const Text('Button Learning')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return CrossAxis();
            }));
          }, child: const Text('Cross axis')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return ForRevision();
            }));
          }, child: const Text('Revision')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return StatefullwidgetLearning();
            }));
          }, child: const Text('List View')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return StackDemoScreen();
            }));
          }, child: const Text('stack')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
              return ColorchangeScreen();
            }));
          }, child: const Text('Color Change')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return Docingridview();
            }));
          }, child: const Text('Doctor In Grid View')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return FirstScreen();
            }));
          }, child: const Text('First Screen')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return GridViewdemo();
            }));
          }, child: const Text('Grid View Demo')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return GridviewbuilderScreen();
            }));
          }, child: const Text('Grid')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return ImagesScreen();
            }));
          }, child: const Text('Image Screen')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context) {
              return ListViewBuilderScreen();
            }));
          }, child: const Text('List View Builder')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return NamescreenConcatination();
            }));
          }, child: const Text('Name Screen')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return RowAndColumnDemo();
            }));
          }, child: const Text('Row And Column')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return ScreenDoc();
            }));
          }, child: const Text('Screen Doctor')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return ScreenlistView();
            }));
          }, child: const Text('Screen List View')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return SecondScreen();
            }));
          }, child: const Text('Second screen')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return StatefullwidgetLearning();
            }));
          }, child: const Text('State full widget learning')),
          Gap(20),
          ElevatedButton(onPressed: (){
            String asss = tFc.text;
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return SwitchlearningScreen(pass: asss,);
            }));
          }, child: const Text('Switch Learning')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return TextfieldtotakeInputfromuser();
            }));
          }, child: const Text('Text Field')),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return WrapnewScreen();
            }));
          }, child: const Text('Wrap new Screen')),
          Gap(20),
          ElevatedButton(onPressed: (){

            String samon = tFc.text; // input store

            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return WelcomeScreen(name: samon,);
            }));
          }, child: const Text('go to welcome screen')),

          Gap(20),

          TextField(
            controller: tFc,
            ),
          Gap(20),
          ElevatedButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (context){
              return SharedpreferencesScreen();
            }));
          }, child: const Text('Data store')),


        ],
      ),
    );
  }
}




