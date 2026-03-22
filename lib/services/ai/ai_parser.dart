import 'dart:convert';

class AiParser {
  static Map<String, dynamic> parseJsonResponse(String rawResponse) {
    try {
      final cleanString = rawResponse.replaceAll('```json', '').replaceAll('```', '').trim();
      return jsonDecode(cleanString) as Map<String, dynamic>;
    } catch (e) {
      return {'error': 'Failed to parse JSON: $e', 'raw': rawResponse};
    }
  }
}
