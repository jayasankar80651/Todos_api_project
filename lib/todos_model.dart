// To parse this JSON data, do
//
//     final todosModelApi = todosModelApiFromJson(jsonString);

import 'dart:convert';

TodosModelApi todosModelApiFromJson(String str) =>
    TodosModelApi.fromJson(json.decode(str));

class TodosModelApi {
  List<Todo> todos;

  TodosModelApi({required this.todos});

  factory TodosModelApi.fromJson(Map<String, dynamic> json) => TodosModelApi(
    todos: List<Todo>.from(json["todos"].map((x) => Todo.fromJson(x))),
  );
}

class Todo {
  int id;
  String todo;
  bool completed;
  

  Todo({
    required this.id,
    required this.todo,
    required this.completed,
   
  });

  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
    id: json["id"],
    todo: json["todo"],
    completed: json["completed"],
    
  );
}
