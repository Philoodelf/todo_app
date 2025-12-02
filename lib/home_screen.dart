import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_app/addtodo.dart';
import 'package:todo_app/todo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Box todoBox = Hive.box<Todo>('todo');
  String? todoText;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('Todo App'),
          backgroundColor: Colors.blueAccent,
        ),
        body: ValueListenableBuilder(
            valueListenable: todoBox.listenable(),
            builder: (context, Box box, widget) {
              if (box.isEmpty) {
                return Center(
                  child: Text('No Todo Available !'),
                );
              } else {
                return ListView.builder(
                  reverse: true,
                  shrinkWrap: true,
                    itemCount: box.length,
                    itemBuilder: (context, index) {
                      Todo todo = box.getAt(index);
                      return ListTile(
                        title: Text(
                          todo.title,
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: todo.isCompleted
                                  ? Colors.green
                                  : Colors.black,
                              decoration: todo.isCompleted
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none),
                        ),
                        leading: Checkbox(
                            value: todo.isCompleted,
                            onChanged: (value) {
                              Todo newTodo =
                                  Todo(isCompleted: value!, title: todo.title);
                              box.putAt(index, newTodo);
                            }),
                        trailing: IconButton(
                          icon: Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            box.deleteAt(index);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text('Todo deleted Successfully')));
                          },
                        ),
                      );
                    });
              }
            }),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blueAccent,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddTodo()),
            );
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
