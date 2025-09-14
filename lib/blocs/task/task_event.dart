import 'package:equatable/equatable.dart';
import '../../models/task.dart';

/// Base class for all Task-related events.
abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => const [];
}

/// Load all tasks from the repository.
class LoadTasks extends TaskEvent {
  const LoadTasks();
}

/// Add a new task.
class AddTask extends TaskEvent {
  final Task task;
  const AddTask(this.task);

  @override
  List<Object?> get props => [task];
}

/// Update an existing task.
class UpdateTask extends TaskEvent {
  final Task task;
  const UpdateTask(this.task);

  @override
  List<Object?> get props => [task];
}

/// Delete a task by its ID.
class DeleteTask extends TaskEvent {
  final String id;
  const DeleteTask(this.id);

  @override
  List<Object?> get props => [id];
}
