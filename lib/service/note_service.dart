import 'package:week2_1/model/note.dart';

class NoteService {


  final List<Note> _notes = [
    Note(title: "1234", description: "5678"),
    Note(title: "abcd", description: "efgh")
  ];

  void removeNote(int index) {
    _notes.removeAt(index);
  }

  get notes => _notes;

}