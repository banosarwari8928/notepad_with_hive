import 'package:hive_ce/hive.dart';
part 'note.g.dart';

@HiveType(typeId: 0)
class Note extends HiveObject {
  @HiveField(0)
  String title;
  @HiveField(1)
  String content;
  @HiveField(2)
  bool completed;
  @HiveField(3)
  DateTime? created_at;
  Note({
    required this.title,
    required this.content,
    required this.completed,
    DateTime? created_at,
  }) : created_at = created_at ?? DateTime.now();
}
