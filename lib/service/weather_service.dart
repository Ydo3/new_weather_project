import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:new_weather_project/models/weather.dart';

class WeatherService {
  Future<Weather> getWeather({String cityUrl = addisUrl}) async {
    try {
      Weather cityObject = Weather.fromJson(
        jsonDecode(
          (await http
                  .get(Uri.parse(cityUrl))
                  .timeout(const Duration(seconds: 20)))
              .body,
        ),
      );

      return cityObject;
    } catch (e) {
      print("unknown error: $e");
      rethrow;
    }
  }
}
