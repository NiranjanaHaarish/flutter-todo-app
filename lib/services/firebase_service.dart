import 'dart:convert';
import 'package:http/http.dart' as http;

class FirebaseService {

  final String baseUrl =
  "https://todo-app-bb08b-default-rtdb.asia-southeast1.firebasedatabase.app/";

  Future getTasks(String userId) async {
    final response =
        await http.get(Uri.parse("$baseUrl/tasks/$userId.json"));

    return json.decode(response.body);
  }

  Future addTask(String userId, Map data) async {
    await http.post(
      Uri.parse("$baseUrl/tasks/$userId.json"),
      body: json.encode(data),
    );
  }

  Future updateTask(String userId, String taskId, Map data) async {
    await http.patch(
      Uri.parse("$baseUrl/tasks/$userId/$taskId.json"),
      body: json.encode(data),
    );
  }

  Future deleteTask(String userId, String taskId) async {
    await http.delete(
      Uri.parse("$baseUrl/tasks/$userId/$taskId.json"),
    );
  }
}