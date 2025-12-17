import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app1/cubit/weather_cubit/weather_cubit.dart';
import 'package:weather_app1/views/search_view.dart';
import 'package:weather_app1/widgets/no_weather_body.dart';
import 'package:weather_app1/widgets/weather_info_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
            'Weather Today',
          style: TextStyle(
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_outlined,size: 30,),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>const SearchView(),
              ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state){
            if(state is WeatherInitial){
              return const NoWeatherBody();
            } else if (state is WeatherLoading){
              return const Center(
                child: CircularProgressIndicator(),
              );
            }else if (state is WeatherSuccess){
              return WeatherInfoBody(weatherModel: state.weatherModel);
            } else if (state is WeatherError){
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.red,
                  ),
                ),
              );
            } else {
              return const Center(
                child: Text(
                  'Something went wrong!',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.red,
                  ),
                ),
              );
            }
          }
      ),


    );
  }
}
