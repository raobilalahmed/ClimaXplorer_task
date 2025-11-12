import '../../data/models/weather_model.dart';
import '../repositories/weather_repository.dart';

class GetWeather {
  final WeatherRepository repository;
  GetWeather(this.repository);

  Future<WeatherData> call(String city) async {
    return await repository.getWeather(city);
  }

  Future<WeatherData> callByLatLng(double lat, double lng, {String? cityName}) async {
    return await repository.getWeatherByLatLng(lat, lng, cityName: cityName);
  }
}
