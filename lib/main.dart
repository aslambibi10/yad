import 'package:flutter/material.dart';
import 'package:my_project_gonna_started/screens/botn.dart';
import 'package:my_project_gonna_started/screens/colorchange_screen.dart';
import 'package:my_project_gonna_started/screens/docingridview.dart';
import 'package:my_project_gonna_started/screens/first_screen.dart';
import 'package:my_project_gonna_started/screens/for_revision.dart';
import 'package:my_project_gonna_started/screens/grid_viewdemo.dart';
import 'package:my_project_gonna_started/screens/gridviewbuilder_screen.dart';
import 'package:my_project_gonna_started/screens/landing_screen.dart';
import 'package:my_project_gonna_started/screens/list_view_builder_screen.dart';
import 'package:my_project_gonna_started/screens/namescreen_concatination.dart';
import 'package:my_project_gonna_started/screens/row_and_column_demo.dart';
import 'package:my_project_gonna_started/screens/screen_doc.dart';
import 'package:my_project_gonna_started/screens/screenlist_view.dart';
import 'package:my_project_gonna_started/screens/second_screen.dart';
import 'package:my_project_gonna_started/screens/row_and_column_demo.dart';
import 'package:my_project_gonna_started/screens/cross_axis.dart';
import 'package:my_project_gonna_started/screens/stack_demo_screen.dart';
import 'package:my_project_gonna_started/screens/images_screen.dart';
import 'package:my_project_gonna_started/screens/statefullwidget_learning.dart';
import 'package:my_project_gonna_started/screens/switchlearning_screen.dart';
import 'package:my_project_gonna_started/screens/textfieldtotake_inputfromuser.dart';
import 'package:my_project_gonna_started/screens/welcome_screen.dart';
import 'package:my_project_gonna_started/screens/wrapnew_screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      //home: const FirstScreen(), //launcher screen
      //home: const SecondScreen(), //launcher screen
      //home: const RowAndColumnDemo(),
     // home: const CrossAxis(),
      //home: const StackDemoScreen(),
      //home: const ImagesScreen(),
      //home: const ScreenlistView(),
      //home: const ListViewBuilderScreen(),
     // home: const ScreenDoc(),
      //home : const ForRevision(),
       // home: const GridViewdemo(),
      //home: const Docingridview(),
      //home: const GridviewbuilderScreen(),
      //home: const Botn(),
      //home: const StatefullwidgetLearning(),
      //home: const ColorchangeScreen(),
      //home: const SwitchlearningScreen(),
      //home: const TextfieldtotakeInputfromuser(),
      //home: const NamescreenConcatination(),
      //home: const WrapnewScreen(),
      home: const LandingScreen(),
      //home: const WelcomeScreen(),

    );
  }
}

