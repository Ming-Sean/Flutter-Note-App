import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key,});

  int _count = 0;

  void _incrementCounter() {
    _count ++;
    print(_count);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: _incrementCounter,
        ),
        appBar: AppBar(
          title: Text("Note App", style: TextStyle(fontSize: 30,),),

        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(child: Text("count: $_count", style: TextStyle(fontSize: 30,))),
            ],
          )
        )
      ),
    );
  }

}