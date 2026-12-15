
import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter/foundation.dart';

class GeminiRemoteDataSource {
  late final GenerativeModel _model;

  GeminiRemoteDataSource() {
    _model = FirebaseAI.googleAI().generativeModel(
      model: 'gemini-3.5-flash-lite',
      generationConfig: GenerationConfig(
        maxOutputTokens: 256,
      ),
    );
  }

  Future<String> generateResponse(String prompt) async {
    const maxAttempts = 3;

    for (int attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        final response = await _model.generateContent([
          Content.text(prompt),
        ]).timeout(
          const Duration(seconds: 30),
        );

        final result = response.text;

        if (result == null || result.trim().isEmpty) {
          throw Exception('Gemini returned an empty response');
        }

        return result.trim();
      } catch (e, stackTrace) {
        debugPrint('ORIGINAL GEMINI ERROR: $e');
        debugPrint('GEMINI ERROR STACK: $stackTrace');

        final error = e.toString();

        final isTemporary =
            error.contains('500') ||
                error.contains('503') ||
                error.contains('UNAVAILABLE') ||
                error.contains('Deadline expired') ||
                error.contains('TimeoutException');

        if (!isTemporary || attempt == maxAttempts) {
          throw Exception(
            'ShopMate AI is temporarily unavailable. '
                'Please try again in a moment.',
          );
        }

        await Future.delayed(
          const Duration(seconds: 2),
        );
      }
    }

    throw Exception('Unable to get an AI response.');
  }
}
