import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key,});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  List<Note> notes = [
    Note(title: "1234", description: "5678"),
    Note(title: "abcd", description: "efgh")
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: (){
              setState(() {
                notes.add(Note(title: "happy", description: "cat"));
              });
            },
            child: const Icon(Icons.add),
          ),
          appBar: AppBar(
            title: Text("Note App", style: TextStyle(fontSize: 30,),),
            centerTitle: true,

          ),
          body: ListView.builder(
            itemCount: notes.length,
            itemBuilder: (BuildContext context, int index) {
              return Container(
                padding: EdgeInsets.all(16),
                margin: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(notes[index].title, style: TextStyle(fontSize: 30,),),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () {
                              setState(() {
                                notes.removeAt(index);
                              });
                            },
                          )
                        ],
                      ),
                      Gap(5),
                      Divider(
                        thickness: 1,
                        indent: 5,
                        endIndent: 5,
                      ),
                      Text(notes[index].description, style: TextStyle(fontSize: 22, color: Colors.grey[200]),),
                    ],
                  ),
              );
            },

          )
      );
  }
}



class Note {
  final String title;
  final String description;

  Note({
    required this.title,
    required this.description,
  });
}