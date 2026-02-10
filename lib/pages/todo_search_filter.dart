import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit/blocs/blocs.dart';

import '../models/todo_model.dart';

class SearchAndFilterTodo extends StatelessWidget {
   SearchAndFilterTodo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          onChanged: (String? searchTerm) {
            if (searchTerm != null) {
                context.read<TodoSearchBloc>().add(SetSearchTermEvent(newSearchTerm: searchTerm));
            }
          },
          decoration: InputDecoration(
            label: Text("Search"),
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.blue.shade50,
            prefixIcon: Icon(Icons.search_outlined),
          ),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            filterButton(context, Filter.all),
            filterButton(context, Filter.active),
            filterButton(context, Filter.completed),
          ],
        ),
      ],
    );
  }

  Widget filterButton(BuildContext context, Filter filter) {
    return TextButton(
      onPressed: () {
        context.read<TodoFilterBloc>().add(ChangeFilterEvent(newFilter: filter));
      },
      child: Text(
        style: TextStyle(fontSize: 16, color: textColor(context, filter)),
        filter == Filter.all
            ? "All"
            : filter == Filter.active
            ? "Active "
            : "Completed",
      ),
    );
  }

  Color textColor(BuildContext context, Filter filter) {
    final currentFilter = context.watch<TodoFilterBloc>().state.filter;
    return currentFilter == filter ? Colors.blue : Colors.grey;
  }
}
