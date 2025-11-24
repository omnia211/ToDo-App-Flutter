import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class TasksService {
  final _db = FirebaseFirestore.instance;

  Stream<List<Task>> getTasks(String uid) {
    return _db
        .collection("users")
        .doc(uid)
        .collection("tasks")
        .snapshots()
        .map((snapshot) =>
        snapshot.docs.map((doc) => Task.fromMap(doc.data())).toList());
  }

  Future<void> addTask(String uid, Task task) async {
    await _db
        .collection("users")
        .doc(uid)
        .collection("tasks")
        .doc(task.id)
        .set(task.toMap());
  }

  Future<void> deleteTask(String uid, String taskId) async {
    await _db
        .collection("users")
        .doc(uid)
        .collection("tasks")
        .doc(taskId)
        .delete();
  }

  Future<void> toggleDone(String uid, Task task) async {
    await _db
        .collection("users")
        .doc(uid)
        .collection("tasks")
        .doc(task.id)
        .update({"isDone": !task.isDone});
  }
}
