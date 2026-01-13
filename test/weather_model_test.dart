import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Test', () {
    test('Weather.fromJson should correctly parse the JSON', () {
      // A realistic sample JSON response from the OpenWeatherMap API for Manila.
      const String jsonString = '''
      {
        "coord": {
          "lon": 120.98,
          "lat": 14.6
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04n"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 28.3,
          "feels_like": 32.8,
          "temp_min": 28,
          "temp_max": 28.3,
          "pressure": 1009,
          "humidity": 78
        },
        "visibility": 10000,
        "wind": {
          "speed": 2.1,
          "deg": 200
        },
        "clouds": {
          "all": 75
        },
        "dt": 1673584800,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1673562385,
          "sunset": 1673603093
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // Decode the JSON string into a Map.
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      // Create a Weather object using the fromJson factory.
      final weather = Weather.fromJSON(jsonMap);

      // Verify that the properties of the Weather object match the JSON data.
      expect(weather.cityName, 'Manila');
      expect(weather.temperature, 28.3);
      expect(weather.mainCondition, 'Clouds');
      expect(weather.humidity, 78);
      expect(weather.windSpeed, 2.1);
    });
  });
}
