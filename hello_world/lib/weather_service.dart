import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  static const String baseUrl = "https://data.api.xweather.com/airquality/forecasts/current";
  static const String clientId = "fuanXVX0R30qL8E0HH79T"; // Ganti dengan Client ID asli
  static const String clientSecret = "KBCiRAaBqGjswB1bngzKZdok0yOBe1MWmvCaC6uQ"; // Ganti dengan Client Secret asli

  Future<double?> getWeather(String city) async {
    final url = Uri.parse("$baseUrl?client_id=$clientId&client_secret=$clientSecret&city=$city");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        // Pastikan struktur data sesuai dengan response API
        double temperature = data["temperature"] ?? 0.0;
        return temperature;
      } else {
        print("Error: ${response.statusCode} - ${response.body}");
        return null;
      }
    } catch (e) {
      print("Exception: $e");
      return null;
    }
  }
}
