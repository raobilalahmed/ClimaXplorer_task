import 'package:flutter_bloc/flutter_bloc.dart';
import 'weather_event.dart';
import 'weather_state.dart';
import '../../domain/usecases/get_weather.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetWeather getWeather;

  WeatherBloc(this.getWeather) : super(WeatherInitial()) {
    on<FetchWeatherByCity>((event, emit) async {
      emit(WeatherLoading());
      try {
        final weather = await getWeather(event.cityName);
        emit(WeatherLoaded(weather, cityName: event.cityName));
      } catch (e) {
        emit(WeatherError(e.toString()));
      }
    });
    on<FetchWeatherByLatLng>((event, emit) async {
      emit(WeatherLoading());
      try {
        final weather = await getWeather.callByLatLng(event.lat, event.lng, cityName: event.cityName);
        emit(WeatherLoaded(weather, cityName: event.cityName));
      } catch (e) {
        emit(WeatherError(e.toString()));
      }
    });
  }
}
