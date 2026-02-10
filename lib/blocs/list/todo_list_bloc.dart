import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/todo_model.dart';

part 'todo_list_event.dart';
part 'todo_list_state.dart';

class TodoListBloc extends Bloc<TodoListEvent, TodoListState> {
  TodoListBloc() : super(TodoListState.initial()) {
    on<AddTodoEvent>(_addTodo);
    on<EditTodoEvent>(_editTodo);
    on<ToggleTodoEvent>(_toggleTodo);
    on<RemoveTodoEvent>(_removeTodo);
  }

  void _addTodo(AddTodoEvent event, Emitter<TodoListState> emit) {
    final newTodo = Todo(desc: event.todoDesc);
    final newTodos = [...state.todos, newTodo];

    emit(state.copyWith(todos: newTodos));
  }

  void _editTodo(EditTodoEvent event, Emitter<TodoListState> emit) {
    final updatedTodo = state.todos.map((e) {
      if (e.id == event.id) {
        return Todo(id: event.id, desc: event.todoDesc, copmleted: e.copmleted);
      }
      return e;
    }).toList();

    emit(state.copyWith(todos: updatedTodo));
  }

  void _toggleTodo(ToggleTodoEvent event, Emitter<TodoListState> emit) {
    final newTodo = state.todos.map((e) {
      if (e.id == event.id) {
        return Todo(id: event.id, desc: e.desc, copmleted: !e.copmleted);
      }
      return e;
    }).toList();
    emit(state.copyWith(todos: newTodo));
  }

  void _removeTodo(RemoveTodoEvent event, Emitter<TodoListState> emit) {
    final newTodo = state.todos
        .where((element) => element.id != event.todo.id)
        .toList();
    emit(state.copyWith(todos: newTodo));
  }


}
