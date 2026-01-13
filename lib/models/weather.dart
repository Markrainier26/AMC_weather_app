class Weather {
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windspeed;


  Weather ({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windspeed,

  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather (
      city: json['name'] ?? 'unknown',
      temperature:  (json['main'] ['temp'] ?? 0).toDouble(),
      description: json['weather'] [0] ['main'] ?? 'Unknown',
      humidity: json['main'] ['humidity'] ?? 0,
      windspeed: (json['wind']['speed'] ?? 0).toDouble(),
    );
  }

}