import 'package:equatable/equatable.dart';

abstract class WeatherEvent extends Equatable {
  const WeatherEvent();

  @override
  List<Object?> get props => [];
}

class FetchWeatherByCity extends WeatherEvent {
  final String cityName;

  const FetchWeatherByCity(this.cityName);

  @override
  List<Object?> get props => [cityName];
}

class FetchWeatherByLatLng extends WeatherEvent {
  final double lat;
  final double lng;
  final String? cityName;

  const FetchWeatherByLatLng(this.lat, this.lng, {this.cityName});

  @override
  List<Object?> get props => [lat, lng, cityName];
}