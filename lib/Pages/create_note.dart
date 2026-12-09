import 'package:flutter/material.dart';
import 'package:hive/l10n/app_localization.dart';
import 'package:hive/models/note.dart';
import 'package:hive_ce/hive.dart';

class CreateNote extends StatefulWidget {
  const CreateNote({super.key});

  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController title = TextEditingController();
  final TextEditingController content = TextEditingController();

  void handleSave() {
    if (_formKey.currentState!.validate()) {
      final box = Hive.box<Note>('notes');
      box.add(Note(title: title.text, content: content.text, completed: false));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('a note inserted succesfully')),
      );
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    title.dispose();
    content.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n!.createnote_appbar),
        actions: [
          MaterialButton(onPressed: handleSave, child: Icon(Icons.check)),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 20),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: title,
                    validator: (value) {
                      if (value!.length == 0 && value.isEmpty) {
                        return "title is required";
                      }
                      if (value.length < 4) {
                        return "title must be at least 4 chars";
                      }
                    },
                    decoration: InputDecoration(
                      enabledBorder: UnderlineInputBorder(),
                      hintText: l10n.title_hint,
                    ),
                  ),
                  SizedBox(height: 15),

                  TextFormField(
                    maxLines: 9,
                    minLines: 4,

                    validator: (value) {
                      if (value!.length == 0 && value.isEmpty) {
                        return "Content is required";
                      }
                      if (value.length < 8) {
                        return "Content must be at least 8 chars";
                      }
                    },
                    controller: content,
                    decoration: InputDecoration(
                      hintText: l10n.content_hint,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
