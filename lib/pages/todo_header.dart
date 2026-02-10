import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/blocs/blocs.dart';

class TodoHeader extends StatelessWidget {
  const TodoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text("TODOS", style: TextStyle(fontSize: 40)),
        BlocListener<TodoListBloc, TodoListState>(
          listener: (context, state) {
            final int activeTodoCount = state.todos
                .where((e) => !e.copmleted)
                .toList()
                .length;

            context.read<TodoActiveCountBloc>().add(CalculateActiveTodoCount(activeTodoCount: activeTodoCount));
          },
          child: BlocBuilder<TodoActiveCountBloc, ActiveTodoCountState>(
            builder: (context, state) {
              return Text(
                "${state.activeTodoCount} items left",
                style: TextStyle(fontSize: 20, color: Colors.redAccent),
              );
            },
          ),
        ),
      ],
    );
  }
}
