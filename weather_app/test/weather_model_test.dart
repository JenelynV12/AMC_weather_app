// test/weather_model_test.dart

import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
// Make sure this import path points to your new weather model file
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model', () {
    // Realistic JSON sample for Manila from the OpenWeatherMap API
    const manilaJsonString = '''
    {
      "name": "Manila",
      "weather": [ { "main": "Clouds" } ],
      "main": { "temp": 30.9, "humidity": 70 },
      "wind": { "speed": 4.63 }
    }
    '''; // Simplified for clarity

    test('Weather.fromJson should correctly parse JSON data', () {
      // Arrange: Decode the JSON string into a Map
      final Map<String, dynamic> jsonMap = jsonDecode(manilaJsonString);

      // Act: Call the fromJson factory
      final weather = Weather.fromJson(jsonMap);

      // Assert: Verify the properties of the created object
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 30.9);
      expect(weather.mainCondition, 'Clouds');
      expect(weather.humidity, 70);
      expect(weather.windSpeed, 4.63);
    });
  });
}
