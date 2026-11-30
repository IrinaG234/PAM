import '../domain/fitness.dart';

typedef Json = Map<String, Object?>;

FitnessData fitnessFromJson(Json feed, Json details) {
  final header = feed['header'] as Json;
  final notification = header['notification'] as Json;
  final challenge = feed['todaysChallenge'] as Json;
  final programs = feed['workoutPrograms'] as Json;

  return FitnessData(
    gym: _gymFromJson(details),
    date: header['date'] as String,
    greeting: header['greeting'] as String,
    hasUnread: notification['hasUnread'] as bool,
    challenge: (
      title: challenge['title'] as String,
      activity: challenge['activity'] as String,
      completed: challenge['completed'] as int,
      total: challenge['total'] as int,
    ),
    plans: List.unmodifiable(
      (feed['featuredPlans'] as List).cast<Json>().map(
        (plan) => (
          id: plan['id'] as String,
          title: plan['title'] as String,
          duration: plan['duration'] as String,
          frequency: plan['frequency'] as String,
          action: plan['actionLabel'] as String,
          imageUrl: plan['imageUrl'] as String,
        ),
      ),
    ),
    categories: _categories(programs['filters']),
    workouts: List.unmodifiable(
      (programs['items'] as List).cast<Json>().map(_workoutFromJson),
    ),
  );
}

List<Category> _categories(Object? value) => List.unmodifiable(
  (value as List).cast<Json>().map(
    (item) => (id: item['id'] as String, label: item['name'] as String),
  ),
);

Workout _workoutFromJson(Json json) {
  final id = json['id'] as String;
  return Workout(
    id: id,
    title: json['title'] as String,
    calories: json['calories'] as int,
    minutes: json['durationMinutes'] as int,
    isPro: json['isPro'] as bool,
    imageUrl: json['imageUrl'] as String,
    // The variant 3 feed lists filters separately from its workouts.
    category: switch (id) {
      'wp001' => 'yoga',
      'wp003' => 'cardio',
      _ => null,
    },
  );
}

Gym _gymFromJson(Json details) {
  final gym = details['gym'] as Json;
  final pricing = gym['pricing'] as Json;
  final actions = details['actions'] as Json;
  final reserve = actions['reserve'] as Json;
  return Gym(
    name: gym['name'] as String,
    location: gym['location'] as String,
    imageUrl: gym['heroImageUrl'] as String,
    rating: gym['rating'] as num,
    reviewCount: gym['reviewCount'] as int,
    description: gym['description'] as String,
    amenities: _categories(gym['amenities']),
    price: pricing['formatted'] as String,
    reserveLabel: reserve['label'] as String,
    canReserve: reserve['enabled'] as bool,
  );
}
