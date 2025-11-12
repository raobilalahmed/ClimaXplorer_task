import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../widgets/autocomplete_widget.dart';
import '../../data/models/weather_model.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';
import '../bloc/weather_state.dart';
import 'seven_day_forecast_page.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<WeatherBloc>().add(const FetchWeatherByCity('Islamabad'));

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: BlocBuilder<WeatherBloc, WeatherState>(
          builder: (context, state) {
            if (state is WeatherLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            } else if (state is WeatherLoaded) {
              final WeatherData weather = state.weather;
              final String cityName = state.cityName ?? 'Islamabad';

              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height * 0.72,
                    decoration: BoxDecoration(
                      color: Colors.blue[400],
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                        bottomLeft: Radius.circular(50),
                        bottomRight: Radius.circular(50),
                      ),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      cityName,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Updated: ${weather.formattedDate.split(' ')[1]}",
                                      style: const TextStyle(
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => PlaceAutocompleteScreen(),
                                    ),
                                  );
                                  
                                  if (result != null && result['lat'] != null && result['lng'] != null) {
                                    context.read<WeatherBloc>().add(
                                      FetchWeatherByLatLng(
                                        double.parse(result['lat']),
                                        double.parse(result['lng']),
                                        cityName: result['cityName'] as String?,
                                      ),
                                    );
                                  }
                                },
                                child: Image(
                                  height: 25,
                                  width: 25,
                                  color: Colors.white,
                                  image: AssetImage(
                                    "assets/icons/search-interface-symbol.png",
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),

                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                          ),
                          child: Column(
                            children: [
                              Image(
                                height: 120,
                                width: 120,
                                image: AssetImage("assets/icons/weather.png"),
                              ),
                              const SizedBox(height: 26),
                              Text(
                                "${(weather.temperatureF - 273.15).toStringAsFixed(1)}°C",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 75,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                weather.weatherType,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                weather.formattedDate.split(' ')[0],
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                const Icon(Icons.air, color: Colors.white),
                                const SizedBox(height: 4),
                                Text(
                                  "${weather.minWindKnots.toStringAsFixed(1)}-${weather.maxWindKnots.toStringAsFixed(1)} kt",
                                  style: const TextStyle(color: Colors.white),
                                ),
                                const Text(
                                  "Wind",
                                  style: TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                const Icon(Icons.opacity, color: Colors.white),
                                const SizedBox(height: 4),
                                Text(
                                  "N/A",
                                  style: const TextStyle(color: Colors.white),
                                ),
                                const Text(
                                  "Humidity",
                                  style: TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                const Icon(Icons.umbrella, color: Colors.white),
                                const SizedBox(height: 4),
                                Text(
                                  "${(weather.precipitationM * 100).toStringAsFixed(1)}%",
                                  style: const TextStyle(color: Colors.white),
                                ),
                                const Text(
                                  "Chance of rain",
                                  style: TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Spacer(),
                      ],
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Today",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => SevenDayForecastPage(weather: weather),
                              ),
                            );
                          },
                          child: Row(
                            children: [
                              Text(
                                "7 days",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(width: 3),
                              Icon(Icons.arrow_forward_ios_sharp, color: Colors.grey,size: 12,)
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: SizedBox(
                      height: 100,
                      child: Builder(
                        builder: (context) {
                          final limited = weather.hourlyForecast.take(12).toList();

                          return ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: limited.length,
                            itemBuilder: (context, index) {
                              final hourly = limited[index];
                              final dt = DateTime.fromMillisecondsSinceEpoch(hourly.ts * 1000).toLocal();

                              final hour = DateFormat('ha').format(dt);

                              return forecastItem(
                                hour,
                                "${hourly.temperatureC.toStringAsFixed(1)}°C",
                                getWeatherIcon(hourly.weatherType),
                                isActive: index == 0,
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  Spacer(),
                ],
              );
            } else if (state is WeatherError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            } else {
              return const Center(
                child: Text(
                  "Search for a city",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
          },
        ),
      ),
    );
  }

  IconData getWeatherIcon(String weatherType) {
    switch (weatherType.toLowerCase()) {
      case "clear":
        return Icons.wb_sunny;
      case "clouds":
        return Icons.cloud;
      case "rain":
        return Icons.grain;
      case "thunderstorm":
        return Icons.flash_on;
      case "snow":
        return Icons.ac_unit;
      default:
        return Icons.wb_sunny;
    }
  }

  Widget forecastItem(
    String time,
    String temp,
    IconData icon, {
    bool isActive = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isActive ? Colors.blue : Colors.transparent,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(time, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 4),
          Icon(icon, color: Colors.yellowAccent),
          const SizedBox(height: 4),
          Text(temp, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
