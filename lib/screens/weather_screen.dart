import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _cityController = TextEditingController();
  Future<Weather>? _weatherFuture;

  void _fetchWeather() {
    setState(() {
      _weatherFuture = WeatherService.getWeather(_cityController.text.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Modern Gradient Background
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A90E2), Color(0xFF50E3C2)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _cityController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Enter city name...",
                    hintStyle: const TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.2),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.search, color: Colors.white),
                      onPressed: _fetchWeather,
                    ),
                  ),
                  onSubmitted: (_) => _fetchWeather(),
                ),
                const SizedBox(height: 40),

                // Weather Content
                Expanded(
                  child: FutureBuilder<Weather>(
                    future: _weatherFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator(color: Colors.white));
                      } else if (snapshot.hasError) {
                        return Center(child: Text("Error: City not found", style: TextStyle(color: Colors.white)));
                      } else if (snapshot.hasData) {
                        final weather = snapshot.data!;
                        return _buildWeatherInfo(weather);
                      }
                      return const Center(child: Text("Search for a city!", style: TextStyle(color: Colors.white, fontSize: 18)));
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherInfo(Weather weather) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          weather.city.toUpperCase(),
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2),
        ),
        const SizedBox(height: 10),
        const Icon(Icons.cloud, size: 100, color: Colors.white), // Generic icon
        const SizedBox(height: 10),
        Text(
          "${weather.temperature.toStringAsFixed(1)}°C",
          style: const TextStyle(fontSize: 64, fontWeight: FontWeight.w200, color: Colors.white),
        ),
        Text(
          weather.description.toUpperCase(),
          style: const TextStyle(fontSize: 18, color: Colors.white70, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 40),

        // Detail Cards
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _detailCard(Icons.water_drop, "Humidity", "${weather.humidity}%"),
            _detailCard(Icons.air, "Wind", "${weather.windspeed} km/h"),
          ],
        )
      ],
    );
  }

  Widget _detailCard(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}