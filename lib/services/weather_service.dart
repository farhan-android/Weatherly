import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {

  final String apiKey = "f0a333b8af74fc49f79379296d688723";

  Future<WeatherModel> getWeather(String city) async {

    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return WeatherModel.fromJson(data);

    } else {

      throw Exception("Weather data not found");

    }
  }
}