import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'services/location_service.dart';
import 'services/weather_service.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const WeatherPage(),
    );
  }
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final LocationService locationService =
  LocationService();

  final WeatherService weatherService =
  WeatherService();

  bool isLoading = false;

  String locationName = 'Getting location...';
  String description = 'Loading weather...';
  String icon = '🌤️';
  String lastUpdated = '';

  double? temperature;
  double? feelsLike;
  double? humidity;
  double? windSpeed;

  @override
  void initState() {
    super.initState();

    getWeather();
  }

  Future<void> getWeather() async {
    if (isLoading) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      // -----------------------------------------
      // STEP 1: GET CURRENT DEVICE LOCATION
      // -----------------------------------------

      final Position position =
      await locationService.getCurrentLocation();

      final double latitude = position.latitude;
      final double longitude = position.longitude;

      debugPrint(
        'CURRENT LATITUDE: $latitude',
      );

      debugPrint(
        'CURRENT LONGITUDE: $longitude',
      );

      // -----------------------------------------
      // STEP 2: GET LOCATION NAME
      // -----------------------------------------

      final String currentLocation =
      await locationService.getLocationName(
        latitude,
        longitude,
      );

      // -----------------------------------------
      // STEP 3: GET WEATHER USING SAME COORDINATES
      // -----------------------------------------

      final WeatherData weather =
      await weatherService.getWeather(
        latitude,
        longitude,
      );

      // -----------------------------------------
      // STEP 4: UPDATE SCREEN
      // -----------------------------------------

      if (!mounted) {
        return;
      }

      setState(() {
        locationName = currentLocation;

        temperature = weather.temperature;

        feelsLike = weather.feelsLike;

        humidity = weather.humidity;

        windSpeed = weather.windSpeed;

        description =
            weatherService.getWeatherDescription(
              weather.weatherCode,
            );

        icon =
            weatherService.getWeatherIcon(
              weather.weatherCode,
            );

        final now = DateTime.now();

        lastUpdated =
        '${now.hour.toString().padLeft(2, '0')}:'
            '${now.minute.toString().padLeft(2, '0')}';

        isLoading = false;
      });
    } catch (e) {
      debugPrint('WEATHER ERROR: $e');

      if (!mounted) {
        return;
      }

      setState(() {
        isLoading = false;
        locationName = 'Unable to get location';
        description = 'Unable to get weather';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst(
              'Exception: ',
              '',
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Weather App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: RefreshIndicator(
        onRefresh: getWeather,

        child: ListView(
          physics:
          const AlwaysScrollableScrollPhysics(),

          padding: const EdgeInsets.all(20),

          children: [
            const SizedBox(height: 25),

            // LOCATION
            Row(
              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [
                const Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 28,
                ),

                const SizedBox(width: 6),

                Flexible(
                  child: Text(
                    locationName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            // WEATHER ICON
            Text(
              icon,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 90,
              ),
            ),

            const SizedBox(height: 10),

            // TEMPERATURE
            Text(
              temperature == null
                  ? '--°C'
                  : '${temperature!.round()}°C',

              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // DESCRIPTION
            Text(
              description,
              textAlign: TextAlign.center,

              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 35),

            // WEATHER CARDS
            Row(
              children: [
                Expanded(
                  child: WeatherCard(
                    icon: Icons.thermostat,
                    title: 'Feels Like',
                    value: feelsLike == null
                        ? '--'
                        : '${feelsLike!.round()}°C',
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: WeatherCard(
                    icon: Icons.water_drop,
                    title: 'Humidity',
                    value: humidity == null
                        ? '--'
                        : '${humidity!.round()}%',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: WeatherCard(
                    icon: Icons.air,
                    title: 'Wind',
                    value: windSpeed == null
                        ? '--'
                        : '${windSpeed!.round()} km/h',
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: WeatherCard(
                    icon: Icons.access_time,
                    title: 'Updated',
                    value: lastUpdated.isEmpty
                        ? '--'
                        : lastUpdated,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            // REFRESH BUTTON
            SizedBox(
              height: 55,

              child: ElevatedButton.icon(
                onPressed:
                isLoading ? null : getWeather,

                icon: isLoading
                    ? const SizedBox(
                  height: 20,
                  width: 20,

                  child:
                  CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                )
                    : const Icon(
                  Icons.refresh,
                ),

                label: Text(
                  isLoading
                      ? 'Getting Weather...'
                      : 'Refresh Weather',

                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Text(
              'Press Refresh to get your current weather',

              textAlign: TextAlign.center,

              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WeatherCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const WeatherCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,

      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 10,
        ),

        child: Column(
          children: [
            Icon(
              icon,
              size: 30,
              color: Colors.blue,
            ),

            const SizedBox(height: 8),

            Text(
              title,

              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              value,

              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}