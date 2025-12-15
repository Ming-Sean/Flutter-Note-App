import 'package:week2_1/model/note.dart';

class NoteService {


  final List<Note> _notes = [
    Note(title: "1234", description: "5678"),
    Note(title: "abcd", description: "efgh")
  ];

  void removeNote(int index) {
    _notes.removeAt(index);
  }

  void addNote({
    required String title,
    required String description,
  }){
    title = title.isEmpty ? "無標題" : title;
    description = description.isEmpty ? "無內容" : description;
    _notes.add(Note(title: title, description: description));
  }

  get notes => _notes;

}