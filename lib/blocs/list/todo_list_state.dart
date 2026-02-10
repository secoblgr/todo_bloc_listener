part of 'todo_list_bloc.dart';

class TodoListState extends Equatable {
  List<Todo> todos;

  TodoListState({required this.todos});

  factory TodoListState.initial() {
    return TodoListState(todos: []);
  }

  @override
  List<Object> get props => [todos];

  TodoListState copyWith({List<Todo>? todos}) {
    return TodoListState(todos: todos ?? this.todos);
  }
}
