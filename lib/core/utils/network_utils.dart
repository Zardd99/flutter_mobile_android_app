import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';

class NetworkUtils {
  static Future<bool> checkServerConnection() async {
    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl/health'),
            headers: {'Accept': 'application/json'},
          )
          .timeout(const Duration(seconds: 5));

      return response.statusCode == 200;
    } catch (e) {
      print('Server connection check failed: $e');
      return false;
    }
  }

  static Future<Map<String, dynamic>> checkEndpoint(String endpoint) async {
    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl$endpoint'),
            headers: {'Accept': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      return {
        'statusCode': response.statusCode,
        'contentType': response.headers['content-type'],
        'bodyLength': response.body.length,
        'bodyPreview': response.body.length > 200
            ? '${response.body.substring(0, 200)}...'
            : response.body,
        'headers': response.headers,
      };
    } catch (e) {
      return {'error': e.toString()};
    }
  }
}
