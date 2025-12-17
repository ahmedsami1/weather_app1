part of 'weather_cubit.dart';

@immutable
sealed class WeatherState {}

final class WeatherInitial extends WeatherState {}

final class WeatherLoading extends WeatherState {}

final class WeatherSuccess extends WeatherState {
  WeatherSuccess({required this.weatherModel});
  final WeatherModel weatherModel;
}

final class WeatherError extends WeatherState {
  WeatherError(this.message);
  final String message;
}


