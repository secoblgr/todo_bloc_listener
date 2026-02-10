import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_cubit/models/todo_model.dart';

part 'todo_filtered_event.dart';
part 'todo_filtered_state.dart';

class TodoFilteredBloc extends Bloc<TodoFilteredEvent, FilteredTodosState> {
  final List<Todo> initialTodos;

  TodoFilteredBloc({required this.initialTodos})
    : super(FilteredTodosState(filteredTodos: initialTodos)) {
    on<CalculateFilteredTodosEvent>((event, emit) {
      emit(state.copyWith(filteredTodos: event.filteredTodos));
    });
  }
}
