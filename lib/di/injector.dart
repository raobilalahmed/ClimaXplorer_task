import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../globals/globals.dart';
import '../features/weather/data/datasources/weather_remote_data_source.dart';
import '../features/weather/data/repositories/weather_repository_impl.dart';
import '../features/weather/domain/repositories/weather_repository.dart';
import '../features/weather/domain/usecases/get_weather.dart';
import '../features/weather/presentation/bloc/weather_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => WeatherRemoteDataSource(sl(), Globals.weatherApiKey));
  sl.registerLazySingleton<WeatherRepository>(() => WeatherRepositoryImpl(remoteDataSource: sl()),);
  sl.registerLazySingleton(() => GetWeather(sl()));
  sl.registerFactory(() => WeatherBloc(sl()));
}

