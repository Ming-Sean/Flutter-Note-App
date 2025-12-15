import 'package:flutter/material.dart';
import 'package:week2_1/component/note_card.dart';
import 'package:week2_1/service/note_service.dart';
import 'package:week2_1/view/input_page.dart';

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
            onPressed: () async {
              final result = await Navigator.push(
                  context, MaterialPageRoute(builder: (context){return InputPage();})
              );

              if (result != null) {
                setState(() {
                  noteService.addNote(title: result[0], description: result[1]);
                });
              }
            },
            child: const Icon(Icons.add),
          ),


          appBar: AppBar(
            title: Text("Note App", style: const TextStyle(fontSize: 30,),),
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
