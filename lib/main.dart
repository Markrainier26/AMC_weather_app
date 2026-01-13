import 'package:flutter/material.dart';
// FIXED: Changed the import to a relative path for a file within your project.
import 'screens/weather_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // This now works because the import is correct and WeatherScreen is recognized.
      home: const WeatherScreen(),
    );
  }
}