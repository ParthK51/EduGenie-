import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:edugenie/utils/api_endpoints.dart';
import 'package:edugenie/models/class_model.dart';
import 'package:edugenie/models/schedule_model.dart';

class AdminService {
  // 1. Create Teacher in Database
  Future<bool> createTeacher(Map<String, String> teacherData) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiEndpoints.baseUrl}/admin/teachers'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(teacherData),
      );
      
      return response.statusCode == 201;
    } catch (e) {
      print('Error creating teacher: $e');
      return false;
    }
  }

  // 2. Create Student Enrollment
  Future<bool> createStudent(Map<String, String> studentData) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiEndpoints.baseUrl}/admin/students'), // Adjust route as needed
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(studentData),
      );
      return response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }

  // 3. Create Class Group
  Future<bool> createClass(Map<String, dynamic> classData) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiEndpoints.baseUrl}/admin/classes'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(classData),
      );
      return response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }
}
