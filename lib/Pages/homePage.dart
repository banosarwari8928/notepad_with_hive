import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hive/Pages/create_note.dart';
import 'package:hive/l10n/app_localization.dart';
import 'package:hive/models/note.dart';
import 'package:hive_ce/hive_ce.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n!.homepage),
        backgroundColor: const Color.fromARGB(255, 13, 111, 156),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              MaterialButton(
                onPressed: () {
                  final box = Hive.box('test');
                  //   We store 2 piece of information in our box
                  box.add(
                    Note(
                      title: "Writting email",
                      content: "email for someone",
                      completed: false,
                    ),
                  );
                  box.put('age', 90);
                },
                color: const Color.fromARGB(255, 27, 122, 134),
                child: Text(l10n.homepage),
              ),
              MaterialButton(
                onPressed: () {
                  final box = Hive.box('test');
                  dynamic name = box.get('name');
                  print(name);
                },
                color: const Color.fromARGB(255, 32, 122, 134),
                child: Text('Read'),
              ),
              MaterialButton(
                onPressed: () {
                  final box = Hive.box('test');
                  //   delete: For deleting one item
                  box.delete('name');
                  //   clear: For deleting all the item in our box
                },
                color: const Color.fromARGB(255, 40, 134, 146),
                child: Text('Delete'),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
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
