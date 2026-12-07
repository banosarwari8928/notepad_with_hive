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
  DateTime? createdAt;
  Note({
    required this.title,
    required this.content,
    required this.completed,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}
