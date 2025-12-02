import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:todo_app/todo.dart';

class AddTodo extends StatelessWidget {
  TextEditingController titleController = TextEditingController();
  Box todoBox = Hive.box<Todo>('todo');
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.blueAccent),
        body: Padding(
            padding: EdgeInsets.all(20),
            child:
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                    labelText: "Title", border: OutlineInputBorder()),
              ),
              SizedBox(
                height: 30,
              ),
              Container(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                    style: ButtonStyle(
                        backgroundColor:
                            MaterialStateProperty.all(Colors.blue)),
                    onPressed: () {
                      if (titleController.text != '') {
                        Todo newTodo = Todo(
                            isCompleted: false, title: titleController.text);
                        todoBox.add(newTodo);
                        Navigator.pop(context);
                      }
                    },
                    child: Text(
                      'Add Todo',
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    )),
              ),
            ])),
      ),
    );
  }
}
