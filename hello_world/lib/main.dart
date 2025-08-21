import 'package:flutter/material.dart';
import 'weather_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  @override
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _cityController = TextEditingController();
  String _weatherInfo = "Masukkan nama kota dan tekan tombol cek suhu.";
  final WeatherService _weatherService = WeatherService();

  void _fetchWeather() async {
    String city = _cityController.text.trim();

    if (city.isEmpty) {
      setState(() {
        _weatherInfo = "Harap masukkan nama kota!";
      });
      return;
    }

    setState(() {
      _weatherInfo = "Mengambil data cuaca...";
    });

    double? temperature = await _weatherService.getWeather(city);

    setState(() {
      if (temperature != null) {
        _weatherInfo = "Suhu sekarang di $city adalah $temperature°C";
      } else {
        _weatherInfo = "Gagal mengambil data cuaca. Coba lagi!";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: "Masukkan Nama Kota",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _fetchWeather,
              child: const Text("Cek Suhu Kota"),
            ),
            const SizedBox(height: 16),
            Text(
              _weatherInfo,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
