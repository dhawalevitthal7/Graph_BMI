import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/fitness_result_model.dart';

class FitnessApiService {
  static Future<FitnessResult> submitFitnessData(Map<String, String> body) async {
    final response = await http.post(
      Uri.parse('https://mb-fitness-1.onrender.com/'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: body,
    );

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      return FitnessResult.fromJson(jsonResponse);
    } else {
      throw Exception('Failed to fetch results');
    }
  }
}
