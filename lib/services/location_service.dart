import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class LocationService {
  Future<Position> getCurrentLocation() async {
    bool serviceEnabled =
    await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception(
        'Location service is disabled. Please enable GPS.',
      );
    }

    LocationPermission permission =
    await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw Exception(
        'Location permission was denied.',
      );
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
        'Location permission is permanently denied. '
            'Please enable it from Settings.',
      );
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
  }

  Future<String> getLocationName(
      double latitude,
      double longitude,
      ) async {
    final Uri url = Uri.parse(
      'https://nominatim.openstreetmap.org/reverse'
          '?lat=$latitude'
          '&lon=$longitude'
          '&format=json'
          '&zoom=10'
          '&addressdetails=1',
    );

    final response = await http.get(
      url,
      headers: {
        'User-Agent': 'weather_app_flutter',
      },
    );

    if (response.statusCode != 200) {
      return 'Current Location';
    }

    final Map<String, dynamic> data =
    jsonDecode(response.body);

    final Map<String, dynamic> address =
        data['address'] ?? {};

    final String? city =
        address['city'] ??
            address['town'] ??
            address['municipality'] ??
            address['village'] ??
            address['county'];

    final String? state = address['state'];

    if (city != null && state != null) {
      return '$city, $state';
    }

    if (city != null) {
      return city;
    }

    if (state != null) {
      return state;
    }

    return 'Current Location';
  }
}