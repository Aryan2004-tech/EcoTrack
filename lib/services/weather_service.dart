import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {

  static const String apiKey =
      "84c73b7a76b035e6603b47608c62edea";

  static Future<Map<String, dynamic>>
  fetchWeather() async {

    final url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/weather?q=Dewas&appid=$apiKey&units=metric",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return {
        "temp": data["main"]["temp"],
        "condition":
        data["weather"][0]["main"],
        "humidity":
        data["main"]["humidity"],
      };
    }

    return {
      "temp": 0,
      "condition": "Unknown",
      "humidity": 0,
    };
  }
}