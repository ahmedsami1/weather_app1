import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app1/models/weather_model.dart';
import 'package:weather_app1/service/weather_api.dart';

part 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState>{
  WeatherCubit(super.initialState);

   late WeatherModel weatherModel;

  Future<void> fetchWeather({required String cityName}) async {

    try {

      weatherModel =
          await WeatherApi().fetchWeather(cityName);
      emit(WeatherSuccess(weatherModel: weatherModel));

    } catch (e) {

      emit(WeatherError( e.toString()));

    }

  }
}