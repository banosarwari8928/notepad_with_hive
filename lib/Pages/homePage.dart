import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hive/Pages/create_note.dart';
import 'package:hive/l10n/app_localization.dart';
import 'package:hive/models/note.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hive_ce_flutter/adapters.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final box = Hive.box<Note>('notes');
  late List<Note> allfetchedNotes;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      allfetchedNotes = box.values.toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n!.homepageAppbar),
        backgroundColor: const Color.fromARGB(173, 255, 155, 6),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ElevatedButton(
            onPressed: () async {
              var box = Hive.box('notes');
              await box.clear();

              // اختیاری: نمایش پیام به کاربر پس از حذف
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('تمام اطلاعات پاک شد')));
            },
            child: Text('پاک کردن جدول'),
          ),
          Text(l10n.homepageTitle),
          Expanded(
            child: GridView.builder(
              itemCount: allfetchedNotes.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
              ),
              itemBuilder: (context, index) {
                final currentNote = allfetchedNotes[index];
                return Card(child: Column(children: [Text(currentNote.title)]));
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromARGB(255, 255, 204, 129),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreateNote()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
