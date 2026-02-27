import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/note_controller.dart';
import '../models/note_model.dart';

class AddNoteView extends StatefulWidget {
  final Note? existingNote;

  const AddNoteView({super.key, this.existingNote});

  @override
  State<AddNoteView> createState() => _AddNoteViewState();
}

class _AddNoteViewState extends State<AddNoteView> {
  final NoteController controller = Get.find<NoteController>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.existingNote != null) {
      titleController.text = widget.existingNote!.title;
      contentController.text = widget.existingNote!.content;
    }
  }

  void saveNote() {
    if (titleController.text.trim().isEmpty &&
        contentController.text.trim().isEmpty) {
      Get.snackbar(
        'Empty Note',
        'Cannot save an empty note',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.grey.shade200,
        colorText: Colors.black,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (widget.existingNote != null) {
      controller.updateNote(
        widget.existingNote!.id,
        titleController.text,
        contentController.text,
      );
    } else {
      final newNote = Note(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: titleController.text,
        content: contentController.text,
        date: DateTime.now(),
      );
      controller.addNote(newNote);
    }
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.existingNote != null ? 'Edit Note' : 'Add Note',
          style: const TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.check, color: Colors.black),
            onPressed: saveNote,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              cursorColor: Colors.black,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              decoration: const InputDecoration(
                hintText: 'Title',
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.grey),
              ),
              maxLines: null,
            ),
            const Divider(color: Colors.grey),
            Expanded(
              child: TextField(
                controller: contentController,
                cursorColor: Colors.black,
                style: const TextStyle(fontSize: 18, color: Colors.black),
                decoration: const InputDecoration(
                  hintText: 'Note content...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.grey),
                ),
                maxLines: null,
                keyboardType: TextInputType.multiline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
