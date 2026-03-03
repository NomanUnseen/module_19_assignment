import 'dart:convert';
import 'package:http/http.dart' as http;
import 'todo_model.dart';

class ApiService {
  // There should be no slash in the base URL
  final String baseUrl = "https://todo-restapi-crud-render.onrender.com";

  // 1. Get All Todos
  Future<List<Todo>> getTodos() async {
    final response = await http.get(Uri.parse('$baseUrl/get_all_todo'));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Todo.fromJson(e)).toList();
    } else {
      throw "Failed to load the list.";
    }
  }

  // 2. Get Single Todo By ID
  Future<Todo?> getTodoById(String id) async {
    final cleanId = id.trim(); // remove the extra space from the ID
    final response = await http.get(Uri.parse('$baseUrl/get_todo_by_id/$cleanId'));

    if (response.statusCode == 200) {
      return Todo.fromJson(jsonDecode(response.body));
    }
    return null; // Not found hole null dibe
  }

  // 3. Create Todo
  Future<void> addTodo(String title, String desc) async {
    final response = await http.post(
      Uri.parse('$baseUrl/create_todo'),
      headers: {"Content-Type": "application/json"}, // JSON header is mandatory
      body: jsonEncode({"title": title, "description": desc}),
    );
    if (response.statusCode == 201) print("Add Success!");
  }

  // 4. Update Todo By ID
  Future<void> updateTodo(String id, String title, String desc) async {
    final cleanId = id.trim(); // ID cleaning
    final response = await http.put( // PUT method for update
      Uri.parse('$baseUrl/update_todo_by_id/$cleanId'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"title": title, "description": desc}),
    );
    if (response.statusCode == 200) print("Update Success!");
  }

  // 5. Delete Todo By ID
  Future<void> deleteTodo(String id) async {
    final cleanId = id.trim(); // ID cleaning
    final response = await http.delete(Uri.parse('$baseUrl/delete_todo_by_id/$cleanId'));
    if (response.statusCode == 200) print("Delete Success!");
  }
}