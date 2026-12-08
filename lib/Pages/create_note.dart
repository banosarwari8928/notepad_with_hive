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
        title: Text(
          l10n!.createnote_appbar,
          style: const TextStyle(color: Color.fromARGB(255, 255, 155, 6)),
        ),
        actions: [
          IconButton(onPressed: handleSave, icon: const Icon(Icons.check)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.all(12),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: title,
                    decoration: InputDecoration(
                      enabledBorder: const UnderlineInputBorder(),
                      hintText: l10n.title_hint,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Title is required";
                      }
                      if (value.trim().length < 3) {
                        return "Title must be at least 3 chars";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    height: 300,
                    child: TextFormField(
                      controller: content,
                      expands: true,
                      minLines: null,
                      maxLines: null,
                      textAlignVertical: TextAlignVertical.top,
                      decoration: InputDecoration(
                        hintText: l10n.content_hint,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
