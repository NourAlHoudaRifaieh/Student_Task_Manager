import 'package:flutter/material.dart';
import 'HomePage.dart';

void main(){
  runApp( StudentTaskManager());
}

class StudentTaskManager extends StatelessWidget {
  StudentTaskManager({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
      ),
      home:  HomePage(),
    );
  }
}
