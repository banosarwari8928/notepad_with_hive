import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive/Pages/homePage.dart';
import 'package:hive/l10n/app_localization.dart';
import 'package:hive/models/note.dart';
import 'package:hive/provider/theme-provider.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:provider/provider.dart';

void main() async {
  // ensureInitialized: For being sure that we initialize the database we call this function
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NoteAdapter());
  await Hive.openBox<Note>('notes');
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    return MaterialApp(
      theme: themeProvider.themeData,
      locale: Locale("fa"),
      supportedLocales: [Locale('en'), Locale('fa'), Locale('ps')],
      localizationsDelegates: [
        AppLocalizations.delegate,
        // 3 classes
        GlobalMaterialLocalizations.delegate, //Icons of our application
        GlobalWidgetsLocalizations.delegate, //Our content
        GlobalCupertinoLocalizations.delegate, //And our cupertino icons
      ],

      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
