import 'package:equatable/equatable.dart';
import '../../models/task.dart';

/// Base class for all Task states.
abstract class TaskState extends Equatable {
  const TaskState();

  @override
  List<Object?> get props => const [];
}

/// Indicates tasks are currently being loaded.
class TaskLoading extends TaskState {
  const TaskLoading();
}

/// Indicates tasks have been successfully loaded.
class TaskLoaded extends TaskState {
  final List<Task> tasks;

  const TaskLoaded(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

/// Represents an error while performing a task operation.
class TaskError extends TaskState {
  final String message;

  const TaskError(this.message);

  @override
  List<Object?> get props => [message];
}
