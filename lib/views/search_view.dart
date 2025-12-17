import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app1/cubit/weather_cubit/weather_cubit.dart';
import 'package:weather_app1/widgets/custom_text_field.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          onPressed: () {

            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_outlined,
          ),
        ),
        title: const Text('Search City'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: CustomTextField(
            hintText: 'Enter city name',
            onSubmitted: (value) async {
              BlocProvider.of<WeatherCubit>(context).fetchWeather(cityName: value);
              if (!context.mounted) return;
              Navigator.pop(context);
            },
          ),
        ),
      ),
    );
  }
}
