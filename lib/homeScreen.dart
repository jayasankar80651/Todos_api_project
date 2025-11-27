import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:todo_api_project/todos_model.dart';

class TodosHomeScreen extends StatefulWidget {
  const TodosHomeScreen({super.key});

  @override
  State<TodosHomeScreen> createState() => _TodosHomeScreenState();
}

class _TodosHomeScreenState extends State<TodosHomeScreen> {
  bool Loading = true;
  TodosModelApi? datafromapi;
  getData() async {
    try {
      String url = "https://dummyjson.com/todos";
      http.Response res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        setState(() {
          datafromapi = TodosModelApi.fromJson(jsonDecode(res.body));
          Loading = false;
        });
      }
    } catch (error) {
      print(error.toString());
    }
  }

  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(title: Text("Todos app"), backgroundColor: Colors.lime),
      body: Loading
          ? const Center(child: CircularProgressIndicator())
          : datafromapi == null
          ? const Center(child: Text("Failed to load Data"))
          : ListView.builder(
              itemCount: datafromapi!.todos.length,
              itemBuilder: (Context, index) {
                final Todo = datafromapi!.todos[index];
                return Container(
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Id: ${Todo.id}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Title:${Todo.todo}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "Completed:${Todo.completed}",
                        style: TextStyle(color: Todo.completed==true?Colors.green:Colors.red,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
