// SIMULATED CR-02 (Adaptive): Unit and regression tests verifying the adapted
// Gemini API endpoint configuration and downstream controller compatibility.
import 'package:educare_app/services/ai_recommendation_controller.dart';
import 'package:educare_app/services/gemini_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SIMULATED CR-02: GeminiService adaptive endpoint configuration', () {
    test('uses updated default gemini-2.5-flash endpoint instead of legacy 1.5',
        () {
      const service = GeminiService();

      expect(service.apiModel, 'gemini-2.5-flash');
      expect(
        service.endpoint,
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent',
      );
      expect(service.endpoint.contains('gemini-1.5-flash'), isFalse);
    });

    test('supports configurable model override and builds valid HTTPS URI', () {
      const service = GeminiService(apiModel: 'gemini-2.5-pro');
      final uri = service.buildRequestUri(apiKey: 'TEST_PLACEHOLDER_KEY');

      expect(uri.scheme, 'https');
      expect(uri.host, 'generativelanguage.googleapis.com');
      expect(uri.path, '/v1beta/models/gemini-2.5-pro:generateContent');
      expect(uri.queryParameters['key'], 'TEST_PLACEHOLDER_KEY');
    });

    test('regression: AiRecommendationController still works with GeminiService',
        () async {
      final controller = AiRecommendationController();
      const args = AiRecommendationArgs(
        subject: 'Mathematics',
        date: null,
        hour: 10,
        minute: 0,
        isAm: true,
        currentTutor: 'Tutor A',
        candidateTutors: ['Tutor A', 'Tutor B', 'Tutor C', 'Tutor D'],
      );

      await controller.fetch(args);

      expect(controller.loading, isFalse);
      expect(controller.result, isNotNull);
      expect(controller.result!.preferred.name, isNot('Tutor A'));
      expect(
        controller.lastNotice,
        'Please select a date for accurate recommendations.',
      );
    });
  });
}
