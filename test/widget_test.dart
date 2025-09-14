// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:todo_bloc_hive/blocs/task/task_bloc.dart';
// import 'package:todo_bloc_hive/blocs/task/task_state.dart';
// import 'package:todo_bloc_hive/screens/home_screen.dart';
// import 'package:todo_bloc_hive/blocs/theme/theme_cubit.dart';

// void main() {
//   testWidgets('HomeScreen shows tasks and reacts to empty state',
//       (WidgetTester tester) async {
//     // Create a fake TaskBloc that starts with empty tasks
//     final taskBloc = TaskBloc();
//     taskBloc.emit(TaskLoaded([])); // empty task list

//     // Provide ThemeCubit
//     final themeCubit = ThemeCubit();

//     // Build HomeScreen
//     await tester.pumpWidget(
//       MultiBlocProvider(
//         providers: [
//           BlocProvider<TaskBloc>.value(value: taskBloc),
//           BlocProvider<ThemeCubit>.value(value: themeCubit),
//         ],
//         child: const MaterialApp(home: HomeScreen()),
//       ),
//     );

//     // Verify empty state text
//     expect(find.text('No tasks yet'), findsOneWidget);

//     // Simulate adding a task directly to Bloc
//     taskBloc.emit(TaskLoaded([
//       taskBloc.state.tasks.isEmpty
//           ? Task(id: '1', title: 'Test Task')
//           : taskBloc.state.tasks[0],
//     ]));

//     await tester.pump();

//     // Verify the task is displayed
//     expect(find.text('Test Task'), findsOneWidget);
//   });
// }
