part of 'todo_active_count_bloc.dart';

abstract class TodoActiveCountEvent extends Equatable {
  const TodoActiveCountEvent();

  @override
  List<Object?> get props => [];
}

class CalculateActiveTodoCount extends TodoActiveCountEvent {
  final int activeTodoCount;

  CalculateActiveTodoCount({required this.activeTodoCount});

  @override
  List<Object?> get props => [activeTodoCount];

}
