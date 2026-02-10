import 'package:flutter/material.dart';
import 'package:todo_cubit/pages/todo_create.dart';
import 'package:todo_cubit/pages/todo_search_filter.dart';
import 'package:todo_cubit/pages/todo_show.dart';
import 'todo_header.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 38.0, horizontal: 20),
            child: Column(
              children: [
                TodoHeader(),
                SizedBox(height: 24),
                TodoCreate(),
                SizedBox(height: 16),
                SearchAndFilterTodo(),
                SizedBox(height: 16),
                ShowTodos(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
