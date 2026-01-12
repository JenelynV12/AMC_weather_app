import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  // Static Constants
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';
  static const String apiKey = 'de2ee855142dcb0cb1f3c940ebdcef91'; // <-- PASTE YOUR KEY

  // By making the service a 'const' class, we can easily create instances
  // for both the real app and for testing (dependency injection).
  const WeatherService();

  // This is now an instance method, not static. This is a best practice.
  Future<Weather> getWeather(String cityName) async {
    // Construct the final URL using the parameters
    final url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

    try {
      final response = await http.get(Uri.parse(url));

      // --- IMPROVED ERROR HANDLING ---
      if (response.statusCode == 200) {
        // Success: Decode the JSON and create a Weather object
        final data = jsonDecode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 401) {
        // Specific error for an invalid or missing API key
        throw Exception('Invalid API Key. Please check your key in weather_service.dart');
      } else if (response.statusCode == 404) {
        // Specific error for a city that wasn't found
        throw Exception('City not found. Please check the spelling.');
      } else {
        // --- IMPORTANT FIX 2 ---
        // Corrected the string formatting for displaying the status code.
        throw Exception('Failed to load weather data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      // General catch-all for network errors or other exceptions
      throw Exception('Failed to connect to the weather service. Check your internet connection.');
    }
  }
}
