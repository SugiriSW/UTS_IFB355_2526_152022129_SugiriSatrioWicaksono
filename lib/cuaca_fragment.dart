import 'package:flutter/material.dart';

class CuacaFragment extends StatelessWidget {
  final Map<String, dynamic> weatherData = {
    'location': 'Jakarta',
    'temperature': 28,
    'condition': 'Cerah',
    'humidity': 65,
    'windSpeed': 12,
    'pressure': 1013,
    'feelsLike': 30,
    'icon': '☀️',
  };

  CuacaFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue[400]!, Colors.blue[800]!],
          ),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.only(top: 60, bottom: 30),
              child: Column(
                children: [
                  Text(
                    weatherData['location'],
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Hari ini',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            // Weather Icon
            Container(
              margin: const EdgeInsets.symmetric(vertical: 30),
              child: Text(
                weatherData['icon'],
                style: const TextStyle(fontSize: 100),
              ),
            ),

            // Temperature
            Text(
              '${weatherData['temperature']}°',
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.w300,
                color: Colors.white,
              ),
            ),

            // Condition
            Text(
              weatherData['condition'],
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 40),

            // Weather Details Card
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Detail Cuaca',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Weather Details Grid
                      Expanded(
                        child: GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                          children: [
                            _buildWeatherDetail('💧', 'Kelembapan', '${weatherData['humidity']}%'),
                            _buildWeatherDetail('💨', 'Angin', '${weatherData['windSpeed']} km/h'),
                            _buildWeatherDetail('📊', 'Tekanan', '${weatherData['pressure']} hPa'),
                            _buildWeatherDetail('🌡️', 'Terasa', '${weatherData['feelsLike']}°'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherDetail(String icon, String title, String value) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              icon,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}