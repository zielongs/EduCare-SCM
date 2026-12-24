/*--------------------------------------------------
Author      : Alyssa Annabelle binti James Pekan
Updated by  : M3 (d-amirah03) - SIMULATED CR-02 (Adaptive)
Tested by   :
Date        : 04 January 2026
Description :
  - Service for interacting with the Gemini API.
  - Handles HTTP requests and response parsing.
--------------------------------------------------*/
import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  static const _apiKey = 'AIzaSyB6X8WALeQJ7HqM_wu1WNhmaNlIVoO1lsc';
  // SIMULATED CR-02 (Adaptive): Externalised Gemini API model configuration
  // and updated legacy gemini-1.5-flash endpoint for newer Gemini API versions.
  static const String defaultApiModel = String.fromEnvironment(
    'GEMINI_MODEL',
    defaultValue: 'gemini-2.5-flash',
  );
  static const String apiBaseUrl =
      'https://generativelanguage.googleapis.com/v1beta/models';

  final String apiModel;

  const GeminiService({this.apiModel = defaultApiModel});

  String get endpoint => '$apiBaseUrl/$apiModel:generateContent';

  Uri buildRequestUri({String? apiKey}) =>
      Uri.parse('$endpoint?key=${apiKey ?? _apiKey}');

  Future<String> generateText(String prompt) async {
    final uri = buildRequestUri();

    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': prompt}
            ]
          }
        ]
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Gemini error ${response.statusCode}: ${response.body}');
    }

    final decoded = jsonDecode(response.body);
    return decoded['candidates'][0]['content']['parts'][0]['text'];
  }
}
