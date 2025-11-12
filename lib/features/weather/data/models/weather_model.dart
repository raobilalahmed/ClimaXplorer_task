class WeatherData {
  final String formattedDate;
  final double temperatureF;
  final double precipitationM;
  final String weatherType;
  final double minTempF;
  final double maxTempF;
  final double minWindKnots;
  final double maxWindKnots;

  final List<DailyWeather> dailyForecast;
  final List<HourlyWeather> hourlyForecast;

  WeatherData({
    required this.formattedDate,
    required this.temperatureF,
    required this.precipitationM,
    required this.weatherType,
    required this.minTempF,
    required this.maxTempF,
    required this.minWindKnots,
    required this.maxWindKnots,
    required this.dailyForecast,
    required this.hourlyForecast,
  });

  @override
  String toString() {
    return 'Date: $formattedDate,'
        ' Temp: ${temperatureF.toStringAsFixed(2)} °F,'
        ' Precipitation: ${precipitationM.toStringAsFixed(6)} m,'
        ' Weather: $weatherType,'
        ' min temp: $minTempF,'
        ' max temp: $maxTempF,'
        ' min knots: $minWindKnots,'
        ' max knots: $maxWindKnots,';
  }
}

class DailyWeather {
  final String date;
  final double temperatureC;
  final String weatherType;

  DailyWeather({
    required this.date,
    required this.temperatureC,
    required this.weatherType,
  });

  @override
  String toString() {
    return 'Date: $date, Temp: ${temperatureC.toStringAsFixed(1)}°C, Weather: $weatherType';
  }
}

class HourlyWeather {
  final int ts;
  final double temperatureC;
  final String weatherType;

  HourlyWeather({
    required this.ts,
    required this.temperatureC,
    required this.weatherType,
  });
}
