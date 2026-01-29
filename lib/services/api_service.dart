import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com';

  Future<String?> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['accessToken'];
    }
    return null;
  }

  Future<List<Task>> fetchTasks(int skip, int limit) async {
    final response = await http.get(
      Uri.parse('$baseUrl/todos?limit=$limit&skip=$skip'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List<dynamic> todos = data['todos'];
      return todos.map((e) => Task.fromJson(e)).toList();
    }
    return [];
  }

  Future<Task?> addTask(String todo, int userId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/todos/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'todo': todo, 'completed': false, 'userId': userId}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Task.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<Task?> updateTask(int id, bool completed) async {
    final response = await http.put(
      Uri.parse('$baseUrl/todos/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'completed': completed}),
    );

    if (response.statusCode == 200) {
      return Task.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<bool> deleteTask(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/todos/$id'));
    return response.statusCode == 200;
  }
}
