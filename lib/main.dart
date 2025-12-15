import 'package:flutter/material.dart';
import 'package:week2_1/model/note.dart';
import 'package:week2_1/component/note_card.dart';
import 'package:week2_1/service/note_service.dart';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key,});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  NoteService noteService = NoteService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: (){
              setState(() {
                noteService.notes.add(Note(title: "happy", description: "cat"));
              });
            },
            child: const Icon(Icons.add),
          ),
          appBar: AppBar(
            title: Text("Note App", style: TextStyle(fontSize: 30,),),
            centerTitle: true,

          ),
          body: ListView.builder(
            itemCount: noteService.notes.length,
            itemBuilder: (BuildContext context, int index) {
              return NoteCard(
                note: noteService.notes[index],
                index: index,
                removeNote: (){
                    setState(() {
                      noteService.removeNote(index);
                    });
                  },
              );
            },

          )
      );
  }
}
