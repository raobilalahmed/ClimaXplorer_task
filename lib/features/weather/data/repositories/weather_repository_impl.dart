import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_remote_data_source.dart';
import '../models/weather_model.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;

  WeatherRepositoryImpl({required this.remoteDataSource});

  @override
  Future<WeatherData> getWeather(String city) async {
    try {
      double lat = 33.6996;
      double lon = 73.0362;

      final data = await remoteDataSource.fetchWeatherByLatLng(lat, lon);
      return _processWeatherData(data);
    } catch (e) {
      throw Exception('Error fetching weather: $e');
    }
  }

  @override
  Future<WeatherData> getWeatherByLatLng(double lat, double lng, {String? cityName}) async {
    try {
      final data = await remoteDataSource.fetchWeatherByLatLng(lat, lng);
      return _processWeatherData(data);
    } catch (e) {
      throw Exception('Error fetching weather: $e');
    }
  }

  WeatherData _processWeatherData(Map<String, dynamic> data) {

      final tsList = data['ts'] as List<dynamic>?;
      final tempList = data['temp-surface'] as List<dynamic>?;
      final tempMinList = data['tempMin-surface'] as List<dynamic>?;
      final tempMaxList = data['tempMax-surface'] as List<dynamic>?;
      final precipList = data['past3hprecip-surface'] as List<dynamic>?;
      final symbolList = data['symbol-surface'] as List<dynamic>?;
      final windUList = data['wind_u-surface'] as List<dynamic>?;
      final windVList = data['wind_v-surface'] as List<dynamic>?;

      if (tsList == null || tsList.isEmpty) {
        throw Exception('Weather data is empty');
      }

      final index = 0;

      final time = tsList[index] ?? 0;
      final temp = tempList?[index] ?? 0.0;
      final tempMin = tempMinList?[index] ?? 0.0;
      final tempMax = tempMaxList?[index] ?? 0.0;
      final precip = precipList?[index] ?? 0.0;
      final symbol = symbolList?[index] ?? 'Clear';
      final windU = windUList?[index] ?? 0.0;
      final windV = windVList?[index] ?? 0.0;

      final minWind = windU < windV ? windU : windV;
      final maxWind = windU > windV ? windU : windV;

      List<DailyWeather> dailyForecast = [];
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      
      Map<String, List<Map<String, dynamic>>> dailyData = {};
      
      for (int i = 0; i < tsList.length; i++) {
        final timestamp = tsList[i];
        if (timestamp == null) continue;
        
        DateTime dt;
        try {
          final tsValue = timestamp is int ? timestamp : timestamp.toInt();
          if (tsValue >= 10000000000) {
            dt = DateTime.fromMillisecondsSinceEpoch(tsValue).toLocal();
          } else {
            dt = DateTime.fromMillisecondsSinceEpoch(tsValue * 1000).toLocal();
          }
        } catch (e) {
          continue;
        }
        
        final dayKey = '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
        final dayDate = DateTime(dt.year, dt.month, dt.day);
        
        if (dayDate.isBefore(today) || 
            (dayDate.year == today.year && dayDate.month == today.month && dayDate.day == today.day)) {
          continue;
        }
        
        if (!dailyData.containsKey(dayKey)) {
          dailyData[dayKey] = [];
        }
        
        dailyData[dayKey]!.add({
          'time': timestamp,
          'temp': tempList?[i] ?? 0.0,
          'symbol': symbolList?[i] ?? 'Clear',
          'dt': dt,
          'dayDate': dayDate,
        });
      }
      
      final sortedDayKeys = dailyData.keys.toList()..sort();
      int dayCount = 0;
      
      for (final dayKey in sortedDayKeys) {
        if (dayCount >= 7) break;
        
        final dayData = dailyData[dayKey]!;
        if (dayData.isEmpty) continue;
        
        double totalTemp = 0.0;
        String mostCommonSymbol = 'Clear';
        Map<String, int> symbolCount = {};
        
        for (final data in dayData) {
          totalTemp += data['temp'] as double;
          final symbol = data['symbol'] as String;
          symbolCount[symbol] = (symbolCount[symbol] ?? 0) + 1;
        }
        
        symbolCount.forEach((symbol, count) {
          if (count > (symbolCount[mostCommonSymbol] ?? 0)) {
            mostCommonSymbol = symbol;
          }
        });
        
        final avgTemp = totalTemp / dayData.length;
        final dayDate = dayData.first['dayDate'] as DateTime;
        
        final dateString = dayDate.toIso8601String().split('T')[0];
        
        dailyForecast.add(DailyWeather(
          date: dateString,
          temperatureC: avgTemp - 273.15,
          weatherType: mostCommonSymbol,
        ));
        
        dayCount++;
      }

      final List<HourlyWeather> hourlyForecast = [];
      final hours = tsList.length;

      for (int i = 0; i < hours; i++) {
        final hourlyTime = tsList[i];
        if (hourlyTime == null) continue;
        
        final hourlyTempK = tempList?[i] ?? 0.0;
        final hourlySymbol = symbolList?[i] ?? 'Clear';

        final tsValue = hourlyTime is int ? hourlyTime : hourlyTime.toInt();
        DateTime dt;
        int timestamp;
        
        if (tsValue >= 10000000000) {
          timestamp = tsValue ~/ 1000;
          dt = DateTime.fromMillisecondsSinceEpoch(tsValue).toLocal();
        } else {
          timestamp = tsValue;
          dt = DateTime.fromMillisecondsSinceEpoch(tsValue * 1000).toLocal();
        }

        final hoursFromNow = dt.difference(now).inHours;
        if (hoursFromNow >= -1 && hourlyForecast.length < 24) {
          hourlyForecast.add(
            HourlyWeather(
              ts: timestamp,
              temperatureC: hourlyTempK.toDouble() - 273.15,
              weatherType: hourlySymbol,
            ),
          );
        }
      }



      final weather = WeatherData(
        formattedDate: DateTime.fromMillisecondsSinceEpoch(time.toInt() * 1000)
            .toLocal()
            .toString(),
        temperatureF: temp.toDouble(),
        precipitationM: precip.toDouble(),
        weatherType: symbol,
        minTempF: tempMin.toDouble(),
        maxTempF: tempMax.toDouble(),
        minWindKnots: minWind.toDouble(),
        maxWindKnots: maxWind.toDouble(),
        dailyForecast: dailyForecast,
        hourlyForecast: hourlyForecast,
      );

      return weather;
  }
}
