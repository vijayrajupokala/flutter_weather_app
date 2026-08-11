# 🌤️ Weather App

A modern Flutter weather application that automatically detects the user's current location and displays real-time weather information based on their GPS coordinates.

The application uses the device's location services to determine the current position and retrieves weather information for that exact location.

## ✨ Features

* 📍 **Live Location Detection**

    * Automatically detects the device's current GPS coordinates.
    * Works dynamically without hard-coded locations.

* 🌡️ **Current Temperature**

    * Displays the current temperature in Celsius.
    * Shows the "Feels Like" temperature.

* 🌤️ **Weather Conditions**

    * Displays the current weather condition.
    * Uses weather icons for different conditions such as clear sky, rain, clouds, snow and thunderstorms.

* 💧 **Humidity**

    * Displays current relative humidity.

* 💨 **Wind Speed**

    * Displays current wind speed in km/h.

* 🔄 **Refresh Weather**

    * Users can refresh the weather manually.
    * The app gets the latest location before requesting weather data.

* 🏙️ **Automatic Location Name**

    * Converts GPS coordinates into a readable city/state location.
    * No fixed city or coordinates are stored in the application.

* 📱 **Android Support**

    * Designed and tested with Flutter on an Android emulator.
    * Can also be used on physical Android devices with location services enabled.

## 🛠️ Technologies Used

* **Flutter**
* **Dart**
* **Geolocator**
* **HTTP**
* **Open-Meteo Weather API**
* **OpenStreetMap Nominatim**
* **Android Studio**
* **Android Emulator**

## 📂 Project Structure

```text
weather_app/
│
├── android/
├── ios/
├── lib/
│   ├── main.dart
│   │
│   └── services/
│       ├── location_service.dart
│       └── weather_service.dart
│
├── test/
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

## 🔄 How It Works

The application follows this process:

```text
Device GPS
    ↓
Current Latitude & Longitude
    ↓
Reverse Geocoding
    ↓
Current City / Location
    ↓
Weather API
    ↓
Current Weather Information
    ↓
Display Weather on Screen
```

The weather request uses the **same latitude and longitude obtained from the device**, ensuring that the weather information corresponds to the detected location.

## 📡 APIs Used

### Open-Meteo

The application uses Open-Meteo to retrieve weather information such as:

* Temperature
* Apparent temperature
* Humidity
* Wind speed
* Weather condition

### OpenStreetMap Nominatim

Nominatim is used to convert GPS coordinates into a readable location name such as:

```text
Hyderabad, Telangana
```

The location is dynamically determined and is not hard-coded into the application.

## 🚀 Getting Started

### Prerequisites

Install the following before running the project:

* Flutter SDK
* Dart SDK
* Android Studio
* Android SDK
* Android Emulator or Android device

Check your Flutter installation:

```bash
flutter doctor
```

### Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

Move into the project:

```bash
cd weather_app
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

## 📍 Location Permissions

The application requires location permission to determine the user's current location.

On Android, make sure the following permissions are configured:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

When the application requests location permission, allow it.

### Android Emulator

When testing with an Android Studio emulator, the emulator uses a **simulated GPS location**.

To change it:

```text
Android Emulator
      ↓
⋮ More
      ↓
Location
      ↓
Set a location
```

A physical Android device can use its actual GPS location.

## 📱 Application Screens

The application displays:

* Current location
* Current temperature
* Weather condition
* Feels-like temperature
* Humidity
* Wind speed
* Last updated time
* Refresh Weather button

## 🔄 Updating Weather

The application is configured to update weather **when the user refreshes the application**.

The refresh process is:

```text
Refresh
   ↓
Get current GPS location
   ↓
Get current location name
   ↓
Request weather for those coordinates
   ↓
Update UI
```

## ⚠️ Notes

Weather information can differ slightly from other weather applications because different services may use different weather models, observation stations and update schedules.

The application does not hard-code a specific city, latitude, longitude or temperature.

## 🎯 Future Improvements

Planned improvements include:

* [ ] Hourly weather forecast
* [ ] 7-day weather forecast
* [ ] Sunrise and sunset information
* [ ] Weather alerts
* [ ] Search for locations
* [ ] Weather-based background animations
* [ ] Dark mode
* [ ] Improved weather icons
* [ ] Automatic periodic weather updates
* [ ] Celsius/Fahrenheit conversion
* [ ] Weather forecast charts

## 👨‍💻 Author

**Vijay Raju Pokala**

B.Tech – Information Technology

Interested in Flutter Development, Mobile Application Development and Software Engineering.

## 📄 License

This project is created for learning and portfolio purposes.
