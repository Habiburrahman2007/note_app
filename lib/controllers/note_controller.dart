import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/note_model.dart';

class NoteController extends GetxController {
  var notes = <Note>[].obs;
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    // Load notes from storage when the controller initializes
    List? storedNotes = box.read<List>('notes');
    if (storedNotes != null) {
      notes.assignAll(storedNotes.map((e) => Note.fromMap(e)).toList());
    }
  }

  void addNote(Note note) {
    notes.add(note);
    saveNotesToStorage();
  }

  void updateNote(String id, String title, String content) {
    int index = notes.indexWhere((note) => note.id == id);
    if (index != -1) {
      notes[index].title = title;
      notes[index].content = content;
      notes[index].date = DateTime.now();
      notes.refresh(); // Tells GetX to update the UI
      saveNotesToStorage();
    }
  }

  void deleteNote(String id) {
    notes.removeWhere((note) => note.id == id);
    saveNotesToStorage();
  }

  void saveNotesToStorage() {
    // Save the list of notes to GetStorage
    box.write('notes', notes.map((note) => note.toMap()).toList());
  }
}
