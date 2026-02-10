import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/widgets/setfiltered_todos.dart';
import 'package:todo_cubit/widgets/todo_item.dart';
import 'package:todo_cubit/blocs/blocs.dart';

class ShowTodos extends StatelessWidget {
  const ShowTodos({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoFilteredBloc>().state.filteredTodos;

    return MultiBlocListener(
      listeners: [
        BlocListener<TodoListBloc, TodoListState>(
          listener: (context, state) {
            final filteredTodos = setFilteredTodos(
              context.read<TodoFilterBloc>().state.filter,
              state.todos,
              context.read<TodoSearchBloc>().state.searchTerm,
            );
            context.read<TodoFilteredBloc>().add(
              CalculateFilteredTodosEvent(filteredTodos: filteredTodos),
            );
          },
        ),
        BlocListener<TodoFilterBloc, TodoFilterState>(
          listener: (context, state) {
            final filteredTodos = setFilteredTodos(
              state.filter,
              context.read<TodoListBloc>().state.todos,
              context.read<TodoSearchBloc>().state.searchTerm,
            );
            context.read<TodoFilteredBloc>().add(
              CalculateFilteredTodosEvent(filteredTodos: filteredTodos),
            );
          },
        ),
        BlocListener<TodoSearchBloc, TodoSearchState>(
          listener: (context, state) {
            final filteredTodos = setFilteredTodos(
              context.read<TodoFilterBloc>().state.filter,
              context.read<TodoListBloc>().state.todos,
              state.searchTerm,
            );
            context.read<TodoFilteredBloc>().add(
              CalculateFilteredTodosEvent(filteredTodos: filteredTodos),
            );
          },
        ),
      ],
      child: ListView.separated(
        primary: false,
        shrinkWrap: true,
        itemCount: todos.length,
        separatorBuilder: (context, index) {
          return Divider(color: Colors.grey);
        },
        itemBuilder: (context, index) {
          return Dismissible(
            onDismissed: (_) {
              context.read<TodoListBloc>().add(
                RemoveTodoEvent(todo: todos[index]),
              );
            },
            confirmDismiss: (_) {
              return showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text("Are you sure?"),
                    content: Text("Do you really want to delete"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text("NO"),
                      ),

                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: Text("YES"),
                      ),
                    ],
                  );
                },
              );
            },
            direction: DismissDirection.endToStart,
            background: showBackground(),
            key: ValueKey(todos[index].id),
            child: TodoItem(todo: todos[index]),
          );
        },
      ),
    );
  }

  Widget showBackground() {
    return Container(
      margin: EdgeInsets.all(5),
      padding: EdgeInsets.symmetric(horizontal: 10),
      color: Colors.redAccent,
      alignment: Alignment.centerRight,
      child: Icon(Icons.delete, size: 30, color: Colors.white),
    );
  }
}
