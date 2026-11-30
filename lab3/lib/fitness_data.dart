import 'dart:convert';

import 'package:flutter/services.dart';

typedef Json = Map<String, dynamic>;
typedef Category = ({String id, String label});
typedef Challenge = ({String title, String activity, int completed, int total});
typedef Plan = ({
  String title,
  String duration,
  String frequency,
  String action,
  String imageUrl,
  String id,
});

class Workout {
  Workout.fromJson(Json json)
    : id = json['id'] as String,
      title = json['title'] as String,
      calories = json['calories'] as int,
      minutes = json['durationMinutes'] as int,
      isPro = json['isPro'] as bool,
      imageUrl = json['imageUrl'] as String;

  final String id, title, imageUrl;
  final int calories, minutes;
  final bool isPro;

  // The supplied JSON lists filters separately from the workouts.
  String? get category => switch (id) {
    'wp001' => 'yoga',
    'wp003' => 'cardio',
    _ => null,
  };
}

class Gym {
  Gym.fromJson(Json page)
    : this._(page['gym'] as Json, page['actions']['reserve'] as Json);

  Gym._(Json gym, Json reserve)
    : name = gym['name'] as String,
      location = gym['location'] as String,
      imageUrl = gym['heroImageUrl'] as String,
      rating = gym['rating'] as num,
      reviewCount = gym['reviewCount'] as int,
      description = gym['description'] as String,
      amenities = (gym['amenities'] as List)
          .cast<Json>()
          .map(
            (item) => (id: item['id'] as String, label: item['name'] as String),
          )
          .toList(),
      price = gym['pricing']['formatted'] as String,
      reserveLabel = reserve['label'] as String,
      canReserve = reserve['enabled'] as bool;

  final String name, location, imageUrl, description, price, reserveLabel;
  final num rating;
  final int reviewCount;
  final List<Category> amenities;
  final bool canReserve;
}

class FitnessData {
  FitnessData.fromJson(Json json)
    : this._(
        json['fitnessHomePage'] as Json,
        Gym.fromJson(json['fitnessGymDetailsPage'] as Json),
      );

  FitnessData._(Json home, this.gym) {
    final header = home['header'] as Json;
    date = header['date'] as String;
    greeting = header['greeting'] as String;
    hasUnread = header['notification']['hasUnread'] as bool;
    final today = home['todaysChallenge'] as Json;
    challenge = (
      title: today['title'] as String,
      activity: today['activity'] as String,
      completed: today['completed'] as int,
      total: today['total'] as int,
    );
    plans = (home['featuredPlans'] as List)
        .cast<Json>()
        .map(
          (plan) => (
            id: plan['id'] as String,
            title: plan['title'] as String,
            duration: plan['duration'] as String,
            frequency: plan['frequency'] as String,
            action: plan['actionLabel'] as String,
            imageUrl: plan['imageUrl'] as String,
          ),
        )
        .toList();
    final programs = home['workoutPrograms'] as Json;
    categories = (programs['filters'] as List)
        .cast<Json>()
        .map(
          (filter) =>
              (id: filter['id'] as String, label: filter['name'] as String),
        )
        .toList();
    workouts = (programs['items'] as List)
        .cast<Json>()
        .map(Workout.fromJson)
        .toList();
  }

  final Gym gym;
  late final String date, greeting;
  late final bool hasUnread;
  late final Challenge challenge;
  late final List<Plan> plans;
  late final List<Category> categories;
  late final List<Workout> workouts;
}

class FitnessRepository {
  const FitnessRepository();

  Future<FitnessData> load() async {
    final source = await rootBundle.loadString('assets/fitness.json');
    return FitnessData.fromJson(jsonDecode(source) as Json);
  }
}
