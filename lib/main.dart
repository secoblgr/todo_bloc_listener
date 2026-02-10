import 'package:flutter/material.dart';
import 'package:todo_cubit/pages/todo_home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/blocs.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TodoFilterBloc>(create: (context) => TodoFilterBloc()),
        BlocProvider<TodoSearchBloc>(create: (context) => TodoSearchBloc()),
        BlocProvider<TodoListBloc>(create: (context) => TodoListBloc()),
        BlocProvider<TodoActiveCountBloc>(
          create: (context) => TodoActiveCountBloc(
            initialActiveTodoCount : context.read<TodoListBloc>().state.todos.length,
          ),
        ),
        BlocProvider<TodoFilteredBloc>(
          create: (context) => TodoFilteredBloc(
            initialTodos: context.read<TodoListBloc>().state.todos,
          ),
        ),
      ],
      child: MaterialApp(
        title: "Todo",
        debugShowCheckedModeBanner: false,
        home: TodoPage(),
      ),
    );
  }
}
