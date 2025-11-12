import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/weather_model.dart';

class SevenDayForecastPage extends StatelessWidget {
  final WeatherData weather;

  const SevenDayForecastPage({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '7-Day Forecast',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: weather.dailyForecast.isEmpty
            ? const Center(
                child: Text(
                  'No forecast data available',
                  style: TextStyle(color: Colors.white),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: weather.dailyForecast.length,
                itemBuilder: (context, index) {
                  final daily = weather.dailyForecast[index];
                  DateTime date;
                  try {
                    if (daily.date.contains('T')) {
                      date = DateTime.parse(daily.date);
                    } else {
                      date = DateTime.parse('${daily.date}T00:00:00');
                    }
                  } catch (e) {
                    date = DateTime.now().add(Duration(days: index + 1));
                  }
                  date = date.toLocal();
                  
                  final isToday = _isToday(date);
                  final dayName = isToday
                      ? 'Today'
                      : DateFormat('EEEE').format(date);
                  final dateStr = DateFormat('MMM d').format(date);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(16),
                      border: isToday
                          ? Border.all(color: Colors.blue, width: 2)
                          : null,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                dayName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                dateStr,
                                style: TextStyle(
                                  color: Colors.grey[400],
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _getWeatherIcon(daily.weatherType),
                        const SizedBox(width: 16),
                        Text(
                          '${daily.temperatureC.toStringAsFixed(1)}°C',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  Icon _getWeatherIcon(String weatherType) {
    switch (weatherType.toLowerCase()) {
      case "clear":
        return const Icon(Icons.wb_sunny, color: Colors.yellow, size: 32);
      case "clouds":
        return const Icon(Icons.cloud, color: Colors.grey, size: 32);
      case "rain":
        return const Icon(Icons.grain, color: Colors.blue, size: 32);
      case "thunderstorm":
        return const Icon(Icons.flash_on, color: Colors.purple, size: 32);
      case "snow":
        return const Icon(Icons.ac_unit, color: Colors.white, size: 32);
      default:
        return const Icon(Icons.wb_sunny, color: Colors.yellow, size: 32);
    }
  }
}

