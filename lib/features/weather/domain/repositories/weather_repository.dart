import '../../data/models/weather_model.dart';

abstract class WeatherRepository {
  Future<WeatherData> getWeather(String city);
  Future<WeatherData> getWeatherByLatLng(double lat, double lng, {String? cityName});
}
