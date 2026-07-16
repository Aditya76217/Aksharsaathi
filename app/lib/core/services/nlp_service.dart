import 'dart:convert';
import 'package:flutter/foundation.dart';

/// Phonetic confusion mapping for Indian Languages and English
class PhoneticCorrection {
  final String originalText;
  final String userInput;
  final String explanation;
  final String language;

  const PhoneticCorrection({
    required this.originalText,
    required this.userInput,
    required this.explanation,
    required this.language,
  });

  Map<String, dynamic> toMap() {
    return {
      'originalText': originalText,
      'userInput': userInput,
      'explanation': explanation,
      'language': language,
    };
  }
}

/// NLP & AI Services (Bhashini API integration wrapper)
/// Handles text-to-speech (TTS), speech-to-text (ASR), translation,
/// text simplification, and phonetic error correction.
class NlpService {
  NlpService._();

  // Bhashini configuration keys placeholder
  static String? _apiKey;
  static String? _userId;
  static String? _appId;

  /// Configure Bhashini client details
  static void configure({
    required String apiKey,
    required String userId,
    required String appId,
  }) {
    _apiKey = apiKey;
    _userId = userId;
    _appId = appId;
  }

  /// Analyze reading input and give smart phonetic feedback on confusions
  /// E.g. "ba" vs "va", "sha" vs "sha", "b" vs "d"
  static PhoneticCorrection analyzePhoneticError({
    required String originalText,
    required String userInput,
    required String languageCode,
  }) {
    final cleanOriginal = originalText.trim().toLowerCase();
    final cleanUser = userInput.trim().toLowerCase();

    if (cleanOriginal == cleanUser) {
      return PhoneticCorrection(
        originalText: originalText,
        userInput: userInput,
        explanation: 'Perfect pronunciation!',
        language: languageCode,
      );
    }

    // Hindi/Devanagari phonetic confusions
    if (languageCode == 'hi') {
      if ((cleanOriginal.contains('ब') && cleanUser.contains('व')) ||
          (cleanOriginal.contains('व') && cleanUser.contains('ब'))) {
        return PhoneticCorrection(
          originalText: originalText,
          userInput: userInput,
          explanation: 'आप "ब" और "व" के बीच भ्रमित हो गए हैं। "ब" में पेट कटा होता है जबकि "व" साधारण होता है।',
          language: 'hi',
        );
      }
      if ((cleanOriginal.contains('श') && cleanUser.contains('ष')) ||
          (cleanOriginal.contains('ष') && cleanUser.contains('श'))) {
        return PhoneticCorrection(
          originalText: originalText,
          userInput: userInput,
          explanation: 'आप तालव्य "श" और मूर्धन्य "ष" के बीच भ्रमित हो गए हैं।',
          language: 'hi',
        );
      }
      if ((cleanOriginal.contains('ज') && cleanUser.contains('झ')) ||
          (cleanOriginal.contains('झ') && cleanUser.contains('ज'))) {
        return PhoneticCorrection(
          originalText: originalText,
          userInput: userInput,
          explanation: 'आप "ज" और "झ" के बीच भ्रमित हो गए हैं। "झ" का उच्चारण थोड़ा भारी होता है।',
          language: 'hi',
        );
      }
    }

    // English phonetic confusions (classic dyslexia patterns)
    if (languageCode == 'en') {
      if ((cleanOriginal.contains('b') && cleanUser.contains('d')) ||
          (cleanOriginal.contains('d') && cleanUser.contains('b'))) {
        return PhoneticCorrection(
          originalText: originalText,
          userInput: userInput,
          explanation: 'You confused "b" with "d". Remember: "b" has a belly in front, while "d" has a back in the rear.',
          language: 'en',
        );
      }
      if ((cleanOriginal.contains('p') && cleanUser.contains('q')) ||
          (cleanOriginal.contains('q') && cleanUser.contains('p'))) {
        return PhoneticCorrection(
          originalText: originalText,
          userInput: userInput,
          explanation: 'You confused "p" with "q". Remember: "p" looks to the right, and "q" looks to the left.',
          language: 'en',
        );
      }
    }

    // Generic response if no specific pattern is found
    return PhoneticCorrection(
      originalText: originalText,
      userInput: userInput,
      explanation: 'Sounds similar, but try speaking more clearly.',
      language: languageCode,
    );
  }

  /// Simplifies a complex sentence to make it easier for a dyslexic child
  static String simplifyText(String text, String languageCode) {
    // For MVP, we provide a rule-based simplification, ready to connect to custom models or Bhashini NMT
    if (languageCode == 'hi') {
      if (text.contains('स्वादिष्ट')) {
        return text.replaceAll('स्वादिष्ट', 'अच्छा');
      }
      if (text.contains('कठिनाई')) {
        return text.replaceAll('कठिनाई', 'मुश्किल');
      }
    }
    if (languageCode == 'en') {
      if (text.contains('beautiful')) {
        return text.replaceAll('beautiful', 'pretty');
      }
      if (text.contains('difficult')) {
        return text.replaceAll('difficult', 'hard');
      }
    }
    return text;
  }

  /// Call Bhashini Text-To-Speech (TTS) Endpoint
  static Future<String?> fetchBhashiniAudio({
    required String text,
    required String languageCode,
  }) async {
    if (_apiKey == null) {
      if (kDebugMode) {
        print('Bhashini not configured. Returning local simulated audio url.');
      }
      return null;
    }

    try {
      // Mock Bhashini request structure (ULCA)
      final requestBody = {
        'pipelineTasks': [
          {
            'taskType': 'tts',
            'config': {
              'language': {'sourceLanguage': languageCode},
              'gender': 'female',
            }
          }
        ],
        'inputData': {
          'input': [
            {'source': text}
          ]
        }
      };

      // In production, make POST request to:
      // https://dhruva.ai4bharat.org/services/feedback/v1/pipeline
      // passing the apiKey in Auth header.

      if (kDebugMode) {
        print('Calling Bhashini TTS with config APIKey: $_apiKey, UserID: $_userId, AppID: $_appId and body: ${jsonEncode(requestBody)}');
      }
      return 'https://simulated-bhashini-audio-url.mp3';
    } catch (e) {
      if (kDebugMode) {
        print('Error calling Bhashini: $e');
      }
      return null;
    }
  }
}
