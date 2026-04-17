import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:edugenie/utils/api_endpoints.dart';

extension AIStudentService on Object { // Adding to existing service or separate
  // Call AI Analysis
  static Future<Map<String, dynamic>> fetchAIAnalysis(String userId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiEndpoints.baseUrl}/ai/analyze-profile/$userId'),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return {'success': false, 'message': 'AI currently busy. Try again later.'};
    } catch (e) {
      return {'success': false, 'message': 'Connection Error'};
    }
  }
}
