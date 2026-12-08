// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homepageAppbar => 'Note';

  @override
  String get homepageTitle => 'Notes';

  @override
  String get homepageDescription => 'Notes sorted based on priority';

  @override
  String get createnote_appbar => 'New Note';

  @override
  String get title_hint => 'Title';

  @override
  String get content_hint => 'More details';

  @override
  String get createnote_button => 'Save';
}
