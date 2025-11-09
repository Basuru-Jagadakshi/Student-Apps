import 'dart:convert';
import 'package:frontend/data/ClassModel.dart';
import 'package:http/http.dart' as http;

class ClassApiService {
  // Base URL for the classes API
  static const String baseUrl = "http://10.110.0.135:9090/classes";

  // Fetch all classes from the API
  Future<List<ClassModel>> fetchAllClasses() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        List<dynamic> responseData = json.decode(response.body);
        List<ClassModel> classes = responseData.map((json) {
          return ClassModel.fromJson(json);
        }).toList();

        return classes;
      } else {
        print("Failed to fetch classes");
        throw Exception("Failed to fetch classes");
      }
    } catch (error) {
      print("Error: $error");
      throw Exception("Failed to fetch classes");
    }
  }

  // Fetch a single class by ID
  Future<ClassModel> fetchSingleClass(int id) async {
    final String url = "$baseUrl/$id";

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        ClassModel singleClass = ClassModel.fromJson(json.decode(response.body));
        return singleClass;
      } else {
        print("Failed to fetch class");
        throw Exception("Failed to fetch class");
      }
    } catch (error) {
      print("Error: $error");
      throw Exception("Failed to fetch class");
    }
  }

  // Add a new class
  Future<ClassModel> addClass(ClassModel classModel) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode(classModel.toJson()),
      );

      print("Response status code: ${response.statusCode}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        ClassModel newClass = ClassModel.fromJson(json.decode(response.body));
        return newClass;
      } else {
        print("Failed to add class, status code: ${response.statusCode}");
        print("Response body: ${response.body}");
        throw Exception("Failed to add class");
      }
    } catch (error) {
      print("Error: $error");
      throw Exception("Failed to add class");
    }
  }

  // Update an existing class
  Future<ClassModel> updateClass(ClassModel classModel) async {
    if (classModel.classId == null) {
      throw Exception("Class ID is required for update");
    }

    final String url = "$baseUrl";

    try {
      final response = await http.put(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: json.encode(classModel.toJson()),
      );

      if (response.statusCode == 200) {
        ClassModel updatedClass = ClassModel.fromJson(json.decode(response.body));
        return updatedClass;
      } else {
        print("Failed to update class, status code: ${response.statusCode}");
        throw Exception("Failed to update class");
      }
    } catch (error) {
      print("Error: $error");
      throw Exception("Failed to update class");
    }
  }

  // Delete a class
  Future<void> deleteClass(int id) async {
    final String url = "$baseUrl/$id";

    try {
      final response = await http.delete(Uri.parse(url));
      print("Response status code: ${response.statusCode}");

      if (response.statusCode != 200) {
        print("Failed to delete class, status code: ${response.statusCode}");
        throw Exception("Failed to delete class");
      }
    } catch (error) {
      print("Error: $error");
      throw Exception("Failed to delete class");
    }
  }
}
