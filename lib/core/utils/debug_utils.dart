import 'package:http/http.dart' as http;

class DebugUtils {
  static void printResponse(http.Response response, {String endpoint = ''}) {
    print('=== RESPONSE DEBUG for $endpoint ===');
    print('Status Code: ${response.statusCode}');
    print('Content-Type: ${response.headers['content-type']}');
    print('Response Body Length: ${response.body.length}');
    print('First 500 chars of response:');
    print(response.body.length > 500 
      ? '${response.body.substring(0, 500)}...' 
      : response.body);
    print('====================================');
  }
}