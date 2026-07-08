import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  static const apiKey = "your-api-key";

  static Future<String> getResponse(String message) async {
  final url = Uri.parse(
    "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$apiKey",
  );

  final prompt = """
    You are Edge AI.

    Rules:
    - Reply naturally.
    - Use Markdown.
    - Use headings.
    - Use bullet points.
    - Use bold text.
    - Keep answers concise unless the user asks for details.
    - If code is requested, include explanation.
    User:
      $message
      """;
  final response = await http.post(
    url,
    headers: {
      "Content-Type": "application/json",
    },
    body: jsonEncode({
      "contents": [
        {
          "parts": [
            {"text": prompt}
          ]
        }
      ]
    }),
  );

  print("Status Code: ${response.statusCode}");
  print("Response:");
  print(response.body);

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);

    return data["candidates"][0]["content"]["parts"][0]["text"];
  }

  return "Something went wrong.";
}
}



