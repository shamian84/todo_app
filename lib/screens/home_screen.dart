import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_bloc_hive/blocs/theme/theme_cubit.dart';
import '../blocs/task/task_bloc.dart';
import '../blocs/task/task_event.dart';
import '../blocs/task/task_state.dart';
import '../widgets/task_tile.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskBloc = context.read<TaskBloc>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Tasks',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: () => context.read<ThemeCubit>().toggle(),
          ),
        ],
        backgroundColor: Colors.blueAccent,
        elevation: 2,
      ),
      body: SafeArea(
        child: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            if (state is TaskLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is TaskLoaded) {
              final tasks = state.tasks;
              if (tasks.isEmpty) {
                return const Center(
                  child: Text(
                    'No tasks yet 🎉',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  taskBloc.add(LoadTasks());
                },
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(12),
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: TaskTile(
                        task: task,
                        onToggle: () {
                          final updatedTask =
                              task.copyWith(completed: !task.completed);
                          taskBloc.add(UpdateTask(updatedTask));
                        },
                        onDelete: () => taskBloc.add(DeleteTask(task.id)),
                      ),
                    );
                  },
                ),
              );
            }

            return const Center(
              child: Text(
                'Something went wrong ⚠️',
                style: TextStyle(fontSize: 16),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pinkAccent,
        elevation: 6,
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddTaskScreen()),
          );

          if (result == true) {
            taskBloc.add(LoadTasks());
          }
        },
        child: const Icon(Icons.add, size: 28, color: Colors.white),
      ),
    );
  }
}
