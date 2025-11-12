import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherRemoteDataSource {
  final http.Client client;
  final String apiKey;

  WeatherRemoteDataSource(this.client, this.apiKey);

  Future<Map<String, dynamic>> fetchWeatherByLatLng(double lat, double lon) async {
    try {
      final uri = Uri.parse('https://api.windy.com/api/point-forecast/v2');

      final body = {
        "lat": lat,
        "lon": lon,
        "model": "gfs",
        "parameters": ["temp", "precip", "ptype", "wind"],
        "levels": ["surface"],
        "key": apiKey,
      };

      final response = await client.post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );


      if (response.statusCode == 200) {

        final decoded = jsonDecode(response.body);
        return decoded;
      } else {
        throw Exception('Failed to fetch weather: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching weather data: $e');
    }
  }
}
