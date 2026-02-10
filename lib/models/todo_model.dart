import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

Uuid uuid = Uuid();

enum Filter { all, active, completed }

class Todo extends Equatable {
  String id;
  String desc;
  bool copmleted;

  Todo({String? id, required this.desc, this.copmleted = false})
    : this.id = id ?? uuid.v4();

  @override
  List<Object> get props => [id, desc, copmleted];
}
