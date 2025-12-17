import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_app1/models/weather_model.dart';

class WeatherApi {
  Dio dio = Dio();

  final String _apiKey = '3dc54d9724254e8daae35915253110';
  final String _baseUrl = 'https://api.weatherapi.com/v1/forecast.json';

  Future<WeatherModel> fetchWeather(String city) async {
    final String url = '$_baseUrl?key=$_apiKey&q=$city';

    try {

      final Response response = await dio.get(url);
      final WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;

    } on DioException catch (e) {

      final String errMessage = e.response?.data ['error']['message'] ?? 'oops! Something went wrong.';
      log('DioException: $errMessage');
      throw  Exception('Failed to load weather data: $errMessage');

    }
  }
}