const String addisUrl =
    'https://api.open-meteo.com/v1/forecast?latitude=9.025&longitude=38.7469&current=temperature_2m,relative_humidity_2m,wind_speed_10m';
const String adamaUrl =
    'https://api.open-meteo.com/v1/forecast?latitude=8.55&longitude=39.2667&current=temperature_2m,relative_humidity_2m,wind_speed_10m';
const String asosaUrl =
    'https://api.open-meteo.com/v1/forecast?latitude=10.0667&longitude=34.5333&current=temperature_2m,relative_humidity_2m,wind_speed_10m';
const String bahirdarUrl =
    'https://api.open-meteo.com/v1/forecast?latitude=11.5936&longitude=37.3908&current=temperature_2m,relative_humidity_2m,wind_speed_10m';
const String diredewaUrl =
    'https://api.open-meteo.com/v1/forecast?latitude=9.5931&longitude=41.8661&current=temperature_2m,relative_humidity_2m,wind_speed_10m';
const String gonderUrl =
    'https://api.open-meteo.com/v1/forecast?latitude=12.6&longitude=37.4667&current=temperature_2m,relative_humidity_2m,wind_speed_10m';
const String awasaUrl =
    'https://api.open-meteo.com/v1/forecast?latitude=7.0621&longitude=38.4763&current=temperature_2m,relative_humidity_2m,wind_speed_10m';
const String jijigaUrl =
    'https://api.open-meteo.com/v1/forecast?latitude=9.35&longitude=42.8&current=temperature_2m,relative_humidity_2m,wind_speed_10m';
const String meqeleUrl =
    'https://api.open-meteo.com/v1/forecast?latitude=14.277&longitude=39.462&current=temperature_2m,relative_humidity_2m,wind_speed_10m';

class Weather {
  final double temperature;
  final double humidity;
  final double windSpeed;
  const Weather({
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
  });
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      temperature: (json['current']['temperature_2m'] as num).toDouble(),
      humidity: (json['current']['relative_humidity_2m'] as num).toDouble(),
      windSpeed: (json['current']['wind_speed_10m'] as num).toDouble(),
    );
  }
}
