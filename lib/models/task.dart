import 'package:hive/hive.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String? note;

  @HiveField(3)
  bool completed;

  Task({
    required this.id,
    required this.title,
    this.note,
    this.completed = false,
    DateTime? dueDate,
  });
  Task copyWith({
    String? id,
    String? title,
    String? note,
    bool? completed,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      note: note ?? this.note,
      completed: completed ?? this.completed,
    );
  }
}
