// lib/models/weather.dart

class Weather {
  // --- PROPERTIES ---
  // FIX #1: Renamed properties to match the UI screen's expectations.
  final String cityName;
  final double temperature;
  final String mainCondition;
  final int humidity;
  final double windSpeed;

  // --- CONSTRUCTOR ---
  // This initializes the object with the required data.
  Weather({
    required this.cityName,
    required this.temperature,
    required this.mainCondition,
    required this.humidity,
    required this.windSpeed,
  });

  // --- FACTORY CONSTRUCTOR: fromJson ---
  // This is a special constructor that builds a Weather object from the
  // raw JSON data (a Map) returned by the OpenWeatherMap API.
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      // FIX #2: Assign the parsed values to the new property names.
      // The 'name' field from the JSON is assigned to our 'cityName' property.
      cityName: json['name'],

      // The 'temp' field (inside 'main') is assigned to our 'temperature' property.
      temperature: (json['main']['temp']).toDouble(),

      // The 'main' field (inside the first 'weather' list item) is assigned to our 'mainCondition' property.
      mainCondition: json['weather'][0]['main'],

      // The 'humidity' field (inside 'main') is assigned to our 'humidity' property.
      humidity: json['main']['humidity'],

      // The 'speed' field (inside 'wind') is assigned to our 'windSpeed' property.
      windSpeed: (json['wind']['speed']).toDouble(),
    );
  }
}
