// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homepageAppBar => 'Notes';

  @override
  String get homepageTitle => 'All Notes';

  @override
  String get homepageDescription => 'Notes based on their priority';

  @override
  String get drawerHeader => 'Note';

  @override
  String get drawerHome => 'Home';

  @override
  String get drawerCreate => 'Create Note';

  @override
  String get drawerManage => 'Manage Note';

  @override
  String get drawerTheme => 'Theme';

  @override
  String get drawerLang => 'Language';

  @override
  String get dark_mode => 'Dark';

  @override
  String get light_mode => 'Light';

  @override
  String get grid => 'Grid View ';

  @override
  String get list => 'List View ';

  @override
  String get createnote_appbar => 'Create New Note';

  @override
  String get title_hint => 'Title';

  @override
  String get content_hint => 'Content';

  @override
  String get createnote_button => 'Save';
}
