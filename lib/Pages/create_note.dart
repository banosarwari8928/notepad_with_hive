import 'package:flutter/material.dart';
import 'package:hive/l10n/app_localization.dart';
// import 'package:hive/l10n/app_localization_en.dart';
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('a note inserted succesfully')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n!.createnote_appbar,
          style: TextStyle(color: Color.fromARGB(255, 255, 155, 6)),
        ),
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
                padding: EdgeInsets.all(12),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: title,
                        decoration: InputDecoration(
                          enabledBorder: UnderlineInputBorder(),
                          hintText: l10n.title_hint,
                        ),
                        validator: (value) {
                          if (value!.length == 0 && value.isEmpty) {
                            return "title is Required";
                          }
                          if (value.length < 3) {
                            return "title mast be at lest 4 Chars";
                          }
                        },
                      ),
                      SizedBox(height: 20),
                      Container(
                        height: 300,
                        child: Expanded(
                          child: TextFormField(
                            controller: content,
                            expands: true,
                            minLines: null,
                            maxLines: null,
                            textAlignVertical: TextAlignVertical.top,
                            decoration: InputDecoration(
                              hintText: l10n.content_hint,
                              border: OutlineInputBorder(),
                            ),
                          ),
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
