import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'presentation/fitness_cubit.dart';
import 'data/http_fitness_repository.dart';
import 'presentation/home_page.dart';

void main() => runApp(const FitnessApp());

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff19bf58)),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: BlocProvider(
        create: (_) => FitnessCubit(const HttpFitnessRepository())..load(),
        child: const HomePage(),
      ),
    );
  }
}
