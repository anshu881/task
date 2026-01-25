import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Using dummyjson.com/comments API
  static const String baseUrl = 'https://dummyjson.com/comments';

  Future<String> fetchRandomMessage() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl?limit=10'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final comments = data['comments'] as List;
        
        if (comments.isNotEmpty) {
          // Get a random comment
          final randomIndex = DateTime.now().millisecondsSinceEpoch % comments.length;
          final comment = comments[randomIndex];
          return comment['body'] as String;
        }
      }
      
      // Fallback message if API fails
      return 'Hello! How are you?';
    } catch (e) {
      // Return fallback message on error
      return 'Hello! How are you?';
    }
  }

  // Bonus: Word meaning API
  Future<Map<String, dynamic>?> fetchWordMeaning(String word) async {
    try {
      final response = await http.get(
        Uri.parse('https://api.dictionaryapi.dev/api/v2/entries/en/$word'),
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List && data.isNotEmpty) {
          final entry = data[0];
          final meanings = entry['meanings'] as List;
          if (meanings.isNotEmpty) {
            final meaning = meanings[0];
            final definitions = meaning['definitions'] as List;
            if (definitions.isNotEmpty) {
              return {
                'word': word,
                'definition': definitions[0]['definition'] as String,
                'partOfSpeech': meaning['partOfSpeech'] as String,
              };
            }
          }
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
