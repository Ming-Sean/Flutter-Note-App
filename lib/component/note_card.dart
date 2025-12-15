import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:week2_1/model/note.dart';

class NoteCard extends StatelessWidget {

  final Note note;
  final int index;
  final VoidCallback removeNote;

  const NoteCard({
    super.key,
    required this.note,
    required this.index,
    required this.removeNote,
  });


  @override
  Widget build(BuildContext context) {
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
              Text(note.title, style: const TextStyle(fontSize: 30,),),
              IconButton(
                icon: Icon(Icons.delete),
                onPressed: removeNote,
              )
            ],
          ),
          Gap(5),
          Divider(
            thickness: 1,
            indent: 5,
            endIndent: 5,
          ),
          Text(note.description, style: TextStyle(fontSize: 22, color: Colors.grey[200]),),
        ],
      ),
    );
  }
}