import 'package:flutter/material.dart';
import 'package:hive/Pages/create_note.dart';
import 'package:hive/l10n/app_localization.dart';
import 'package:hive/models/note.dart';
import 'package:hive/provider/theme-provider.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final box = Hive.box<Note>('notes');

  late List<Note> allNotes;
  @override
  void initState() {
    super.initState();
    setState(() {
      allNotes = box.values.toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    dynamic l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.homepageAppBar)),

      drawer: Drawer(
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            DrawerHeader(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    l10n.drawerHeader,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            ListTile(
              title: Text(l10n.drawerHome),
              leading: Icon(Icons.home),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 8),
            ListTile(
              title: Text(l10n.drawerCreate),
              leading: Icon(Icons.note_add),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CreateNote()),
                );
              },
            ),
            SizedBox(height: 8),
            ListTile(
              title: Text(l10n.drawerManage),
              leading: Icon(Icons.manage_accounts_outlined),
              onTap: () {},
            ),
            SizedBox(height: 8),

            PopupMenuButton(
              onSelected: (value) {
                context.read<ThemeProvider>().ToggleTheme(value);
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: "dark", child: Text("Dark")),

                PopupMenuItem(value: "light", child: Text("Light")),
              ],
              child: ListTile(
                leading: Icon(Icons.dark_mode_outlined),
                title: Text(l10n.drawerTheme),
              ),
            ),

            ListTile(
              title: Text(l10n.drawerLang),
              leading: Icon(Icons.language),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.homepageTitle, style: TextStyle(fontSize: 28)),
            SizedBox(height: 8),
            Text(l10n.homepageDescription),
            SizedBox(height: 8),
            Expanded(
              child: GridView.builder(
                itemCount: allNotes.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisExtent: 120,
                  crossAxisCount: 2,
                  crossAxisSpacing: 5,
                ),
                itemBuilder: ((context, index) {
                  final currentNote = allNotes[index];
                  return Card(
                    child: Padding(
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentNote.title,
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            currentNote.content,
                            style: TextStyle(
                              fontSize: 15,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreateNote()),
          );
        },
        child: Icon(Icons.note_add),
      ),
    );
  }
}
