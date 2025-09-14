import 'package:hive/hive.dart';
import '../models/task.dart';

/// Handles all Hive database operations for Task objects.
class TaskRepository {
  // Lazily open the tasks box to ensure it’s available.
  late final Box<Task> _box;

  TaskRepository() {
    _box = Hive.box<Task>('tasksBox');
  }

  /// Retrieve all stored tasks.
  List<Task> getAll() => _box.values.toList();

  /// Add a new task.
  Future<void> add(Task task) async {
    await _box.put(task.id, task);
  }

  /// Update an existing task.
  ///
  /// If the task’s fields were modified directly, calling [save] will persist them.
  /// You could also re-put with [_box.put] for consistency.
  Future<void> update(Task task) async {
    // Using put ensures updates even if Task isn't a HiveObject
    await _box.put(task.id, task);
  }

  /// Delete a task by its ID.
  Future<void> delete(String id) async {
    await _box.delete(id);
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}
