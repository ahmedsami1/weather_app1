import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app1/cubit/weather_cubit/weather_cubit.dart';
import 'package:weather_app1/views/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit(WeatherInitial()),
      child: BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {
          MaterialColor themeColor = Colors.teal;

          if (state is WeatherSuccess) {
            themeColor = getThemeColor(state.weatherModel.condition);
          }

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              useMaterial3: false,
              primarySwatch: themeColor,
              scaffoldBackgroundColor: themeColor.shade100,
            ),
            home: const HomeView(),
          );
        },
      ),
    );
  }
}



MaterialColor getThemeColor(String condition) {
  final c = condition.toLowerCase();

  // Thunder
  if (c.contains('thunder')) {
    return Colors.deepPurple;
  }

  // Snow / Ice
  if (c.contains('snow') ||
      c.contains('sleet') ||
      c.contains('ice') ||
      c.contains('blizzard') ||
      c.contains('freezing')) {
    return Colors.blueGrey;
  }

  // Rain / Drizzle / Showers
  if (c.contains('rain') ||
      c.contains('drizzle') ||
      c.contains('shower')) {
    return Colors.blue;
  }

  // Fog / Mist
  if (c.contains('fog') || c.contains('mist')) {
    return Colors.grey;
  }

  // Cloudy / Overcast
  if (c.contains('cloud') || c.contains('overcast')) {
    return Colors.grey;
  }

  // Clear / Sunny
  if (c.contains('sunny') || c.contains('clear')) {
    return Colors.orange;
  }

  // Fallback
  return Colors.teal;
}


