import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:to_do_list/Utils/dialogue_box.dart';
import 'package:to_do_list/constants.dart';
import 'package:to_do_list/Utils/todo_tile.dart';
import 'package:to_do_list/data/database.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ignore: unused_field
  final Box _myBox = Hive.box('mybox');
  final _controller = TextEditingController();
  bool taskCompleted = false;
  ToDoDatabase db = ToDoDatabase();

  @override
  void initState() {
    //if this is first time ever opening the app
    if (_myBox.get("TODOLIST") == null) {
      db.createInitialData();
    } else {
      //already opened the app
      db.loadData();
    }
    super.initState();
  }

  void clickCheckBox(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateDataBase();
  }

  //saves new task
  void saveNewTask() {
    setState(() {
      db.toDoList.add([_controller.text, false]);
      _controller.clear();
    });
    db.updateDataBase();
    Navigator.of(context).pop();
  }

  //cancel the new task field and emties it
  void cancelNewtask() {
    setState(() {
      _controller.clear();
    });
    Navigator.of(context).pop();
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogueBox(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: cancelNewtask,
        );
      },
    );
  } //delete task

  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDataBase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: headerColor,
        surfaceTintColor: Colors.transparent,
        title: Center(
          child: Text(
            'To Do',
            style: TextStyle(
              color: headerfontColor,
              fontSize: 33,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        elevation: 10, // Shadow ki depth (Default 0 ya 4 hoti hai)
        shadowColor: Colors.black.withValues(alpha: 0.3), // Shadow ka rang
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        backgroundColor: headerColor,
        foregroundColor: bodyfontColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: db.toDoList.length,
          itemBuilder: (context, index) {
            return TodoTile(
              task: db.toDoList[index][0],
              taskCompleted: db.toDoList[index][1],
              onChanged: (value) => clickCheckBox(value, index),
              deleteFunction: (context) => deleteTask(index),
            );
          },
        ),
      ),
    );
  }
}
