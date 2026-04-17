import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:edugenie/utils/api_endpoints.dart';
import 'package:edugenie/models/class_model.dart';

class ClassService {
  // 1. Fetch Schedule/Classes for a Teacher
  Future<List<ClassModel>> fetchTeacherClasses(String teacherId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiEndpoints.baseUrl}/teacher/classes/$teacherId'),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body)['classes'];
        return data.map((json) => ClassModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print('Error fetching teacher classes: $e');
      return [];
    }
  }
}
