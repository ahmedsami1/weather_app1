class WeatherModel {

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['location']['name'],
      temp: json['current']['temp_c'].toDouble(),
      maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'].toDouble(),
      minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c'].toDouble(),
      lastUpdated: DateTime.parse(json['current']['last_updated']),
      condition: json['current']['condition']['text'],
      conditionIcon: json['current']['condition']['icon'],
    );
  }

  WeatherModel({
    required this.cityName,
    required this.temp,
    required this.maxTemp,
    required this.minTemp,
    required this.lastUpdated,
    required this.condition,
    required this.conditionIcon,
  });
  final String cityName;
  final double temp;
  final double maxTemp;
  final double minTemp;
  final DateTime lastUpdated;
  final String condition;
  final String conditionIcon;
}