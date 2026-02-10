part of 'todo_filtered_bloc.dart';

abstract class TodoFilteredEvent extends Equatable {
  const TodoFilteredEvent();

  @override
  List<Object?> get props => [];
}

class CalculateFilteredTodosEvent extends TodoFilteredEvent {
  final List<Todo> filteredTodos;

  CalculateFilteredTodosEvent({required this.filteredTodos});

  @override
  List<Object?> get props => [filteredTodos];


}