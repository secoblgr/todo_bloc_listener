import '../models/todo_model.dart';

List<Todo> setFilteredTodos(
    Filter filter,
    List<Todo> todos,
    String searchTerm,
    ) {
  List<Todo> filteredTodos;
  switch (filter) {
    case Filter.active:
      filteredTodos = todos.where((Todo todo) => !todo.copmleted).toList();
      break;
    case Filter.completed:
      filteredTodos = todos.where((Todo todo) => todo.copmleted).toList();
      break;
    case Filter.all:
    filteredTodos = todos;
      break;
  }

  if (searchTerm.isNotEmpty) {
    filteredTodos = filteredTodos
        .where((Todo todo) => todo.desc.toLowerCase().contains(searchTerm))
        .toList();
  }
  return filteredTodos;
}