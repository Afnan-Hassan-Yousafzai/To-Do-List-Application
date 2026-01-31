import 'package:hive/hive.dart';

class ToDoDatabase {
  List toDoList = [];
  //refernce our box
  // ignore: unused_field
  //final _myBox = Hive.openBox('myBox');
  final _myBox = Hive.box('mybox');
  // final Box _myBox = Hive.box('mybox');
  //run this method if this is 1st time ever openeing the app
  void createInitialData() {
    toDoList = [
      ['Tap + to add a task..', false],
      ['Slide left to delete..', false],
    ];
  }

  //load the data from database
  void loadData() {
    toDoList = _myBox.get("TODOLIST");
  }

  //Update the database
  void updateDataBase() {
    _myBox.put('TODOLIST', toDoList);
  }
}
