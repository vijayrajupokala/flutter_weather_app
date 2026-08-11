import 'dart:convert';

import 'package:http/http.dart' as http;

class WeatherData {
  final double temperature;
  final double feelsLike;
  final double humidity;
  final double windSpeed;
  final int weatherCode;

  WeatherData({
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.weatherCode,
  });
}

class WeatherService {
  Future<WeatherData> getWeather(
      double latitude,
      double longitude,
      ) async {
    final Uri url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
          '?latitude=$latitude'
          '&longitude=$longitude'
          '&current='
          'temperature_2m,'
          'relative_humidity_2m,'
          'apparent_temperature,'
          'wind_speed_10m,'
          'weather_code'
          '&temperature_unit=celsius'
          '&wind_speed_unit=kmh'
          '&timezone=auto',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception(
        'Unable to get weather data.',
      );
    }

    final Map<String, dynamic> data =
    jsonDecode(response.body);

    final Map<String, dynamic> current =
    data['current'];

    return WeatherData(
      temperature:
      (current['temperature_2m'] as num).toDouble(),
      feelsLike:
      (current['apparent_temperature'] as num).toDouble(),
      humidity:
      (current['relative_humidity_2m'] as num).toDouble(),
      windSpeed:
      (current['wind_speed_10m'] as num).toDouble(),
      weatherCode:
      current['weather_code'] as int,
    );
  }

  String getWeatherDescription(int code) {
    switch (code) {
      case 0:
        return 'Clear sky';

      case 1:
        return 'Mainly clear';

      case 2:
        return 'Partly cloudy';

      case 3:
        return 'Overcast';

      case 45:
      case 48:
        return 'Foggy';

      case 51:
      case 53:
      case 55:
        return 'Drizzle';

      case 61:
      case 63:
      case 65:
        return 'Rain';

      case 71:
      case 73:
      case 75:
        return 'Snow';

      case 80:
      case 81:
      case 82:
        return 'Rain showers';

      case 95:
        return 'Thunderstorm';

      case 96:
      case 99:
        return 'Thunderstorm with hail';

      default:
        return 'Unknown';
    }
  }

  String getWeatherIcon(int code) {
    if (code == 0) {
      return '☀️';
    }

    if (code == 1 || code == 2) {
      return '🌤️';
    }

    if (code == 3) {
      return '☁️';
    }

    if (code == 45 || code == 48) {
      return '🌫️';
    }

    if (code >= 51 && code <= 67) {
      return '🌧️';
    }

    if (code >= 71 && code <= 77) {
      return '❄️';
    }

    if (code >= 80 && code <= 82) {
      return '🌦️';
    }

    if (code >= 95) {
      return '⛈️';
    }

    return '🌤️';
  }
}