import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class GeminiService {
  // Replace with your own key
  static const String apiKey =
      "your-api";

  static const String model = "gemini-2.5-flash";

  static Future<String> getResponse(String message) async {
    try {
      final url = Uri.parse(
        "https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent",
      );

      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "x-goog-api-key": apiKey,
        },
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {
                  "text": """
You are Edge AI.

Rules:
- Reply naturally.
- Use Markdown.
- Use headings when useful.
- Use bullet points when useful.
- Keep answers concise unless asked for details.

User:
$message
"""
                }
              ]
            }
          ]
        }),
      );

      debugPrint("========== GEMINI ==========");
      debugPrint("Status Code: ${response.statusCode}");
      debugPrint(response.body);
      debugPrint("============================");

      if (response.statusCode == 200) {
  final data = jsonDecode(response.body);

  return data["candidates"][0]["content"]["parts"][0]["text"];
}

if (response.statusCode == 429) {
  return "⚠️ Gemini quota exceeded.\n\nPlease try again later or use another API key.";
}

if (response.statusCode == 401) {
  return "❌ Invalid API key.";
}

if (response.statusCode == 403) {
  return "❌ Access denied.";
}

return "⚠️ Error ${response.statusCode}\n${response.body}";
    } catch (e, stackTrace) {
      debugPrint("Gemini Exception:");
      debugPrint(e.toString());
      debugPrint(stackTrace.toString());

      return "Something went wrong.\n$e";
    }
  }
}