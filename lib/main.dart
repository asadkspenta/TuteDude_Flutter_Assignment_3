import 'package:flutter/material.dart';
import 'package:tutedude_assignment_three/home_page.dart';

void main(){
  runApp(MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Assignment Three"),
        ),
        body: HomePage(),
      )
    );
  }
}