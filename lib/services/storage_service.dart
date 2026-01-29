import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import '../models/task_model.dart';

class StorageService {
  final _box = GetStorage();

  void saveToken(String token) {
    _box.write('token', token);
  }

  String? getToken() {
    return _box.read('token');
  }

  void removeToken() {
    _box.remove('token');
  }

  void saveTasks(List<Task> tasks) {
    final List<Map<String, dynamic>> tasksJson = tasks
        .map((e) => e.toJson())
        .toList();
    _box.write('tasks', jsonEncode(tasksJson));
  }

  List<Task> getTasks() {
    final String? tasksString = _box.read('tasks');
    if (tasksString == null) return [];

    final List<dynamic> decoded = jsonDecode(tasksString);
    return decoded.map((e) => Task.fromJson(e)).toList();
  }
}
