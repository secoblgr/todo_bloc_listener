import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'todo_active_count_event.dart';
part 'todo_active_count_state.dart';

class TodoActiveCountBloc
    extends Bloc<TodoActiveCountEvent, ActiveTodoCountState> {
  final int initialActiveTodoCount;
  TodoActiveCountBloc({required this.initialActiveTodoCount})
    : super(ActiveTodoCountState(activeTodoCount: initialActiveTodoCount)) {
    on<CalculateActiveTodoCount>((event, emit) {
      emit(state.copyWith(activeTodoCount: event.activeTodoCount));
    });
  }
}
