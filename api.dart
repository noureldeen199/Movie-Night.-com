import 'dart:convert';
import 'package:http/http.dart' as http;

// Placeholder API service. Replace baseUrl with your Admin Panel API or Firebase functions.
class ApiService {
  static const baseUrl = 'https://your-api.example.com';

  static Future fetchContent({String? q}) async {
    final uri = Uri.parse('\$baseUrl/content?q=\${q ?? ''}');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception('Failed to fetch content');
    }
  }
}
