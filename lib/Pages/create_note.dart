import 'package:flutter/material.dart';
import 'package:hive/l10n/app_localization.dart';
import 'package:hive/l10n/app_localization_en.dart';
import 'package:hive/models/note.dart';
import 'package:hive_ce/hive.dart';

class CreateNote extends StatefulWidget {
  const CreateNote({super.key});

  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController title = TextEditingController();
  TextEditingController content = TextEditingController();
  void handleSave() {
    if (_formKey.currentState!.validate()) {
      final box = Hive.box('notes');
      box.add(Note(title: title.text, content: content.text, completed: false));
    }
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
          child: Column(
            children: [
              Container(
                color: Colors.white,
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: title,
                        validator: (value) {
                          if (value!.length == 0 && value.isEmpty) {
                            return "must not be null";
                          }
                          if (value.length < 4) {
                            return "must be more than 8";
                          }
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          enabledBorder: UnderlineInputBorder(),
                          hintText: l10n!.title_hint,
                        ),
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        expands: true,
                        maxLines: null,
                        minLines: null,
                        validator: (value) {
                          if (value!.length == 0 && value.isEmpty) {
                            return "must not be null";
                          }
                          if (value.length < 8) {
                            return "must be more than 8";
                          }
                        },
                        controller: content,
                        decoration: InputDecoration(
                          enabledBorder: UnderlineInputBorder(),
                          border: OutlineInputBorder(),
                          hintText: l10n!.content_hint,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
