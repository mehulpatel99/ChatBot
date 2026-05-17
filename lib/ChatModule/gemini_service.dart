import 'dart:convert';

import 'package:chatbot/services/server_config.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:http/http.dart' as http;

class GeminiService {
  final String apiKey = ServerConfig.GeminiKey;

  Stream<String> streamGenerateContent(
      String prompt,
      ) async* {

    final model = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: apiKey,
    );

    final content = [
      Content.text(prompt),
    ];

    final response = model.generateContentStream(content);
    String fullText = "";

    await for (final chunk in response) {
      final text = chunk.text ?? "";
      fullText += text;
      yield fullText;
    }
  }
}