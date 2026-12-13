import 'package:flutter/material.dart';
import 'package:hive/l10n/app_localization.dart';
import 'package:hive/l10n/app_localization_en.dart';

class CreateNote extends StatefulWidget {
  const CreateNote({super.key});

  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController title = TextEditingController();
  TextEditingController content = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.createnote_appbar),
        actions: [MaterialButton(onPressed: () {}, child: Icon(Icons.check))],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: title,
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
          ],
        ),
      ),
    );
  }
}
