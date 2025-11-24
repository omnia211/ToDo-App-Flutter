import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/tasks_service.dart';

class TasksProvider extends ChangeNotifier {
  final _service = TasksService();
  String uid = "";
  List<Task> tasks = [];

  void setUid(String id) {
    uid = id;
    listenToTasks();
  }

  listenToTasks() {
    _service.getTasks(uid).listen((taskList) {
      tasks = taskList;
      notifyListeners();
    });
  }

  addTask(String title) {
    final newTask = Task(id: DateTime.now().toString(), title: title);
    _service.addTask(uid, newTask);
  }

  deleteTask(String id) => _service.deleteTask(uid, id);

  toggle(Task t) => _service.toggleDone(uid, t);
}
