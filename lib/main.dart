import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key,});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  List<Widget> containers = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: (){
              setState(() {
                containers = List.from(containers);
                containers.add(Container(height: 100, color: Colors.red));
                containers.add(Container(height: 100, color: Colors.yellow));
              });
              print(containers);
            },
          ),
          appBar: AppBar(
            title: Text("Note App", style: TextStyle(fontSize: 30,),),
            centerTitle: true,

          ),
          body: ListView(
            children: containers
          )
      );
  }
}