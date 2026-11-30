typedef Category = ({String id, String label});
typedef Challenge = ({String title, String activity, int completed, int total});
typedef Plan = ({
  String id,
  String title,
  String duration,
  String frequency,
  String action,
  String imageUrl,
});

class Workout {
  const Workout({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.calories,
    required this.minutes,
    required this.isPro,
    this.category,
  });

  final String id, title, imageUrl;
  final int calories, minutes;
  final bool isPro;
  final String? category;
}

class Gym {
  const Gym({
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.description,
    required this.price,
    required this.reserveLabel,
    required this.rating,
    required this.reviewCount,
    required this.amenities,
    required this.canReserve,
  });

  final String name, location, imageUrl, description, price, reserveLabel;
  final num rating;
  final int reviewCount;
  final List<Category> amenities;
  final bool canReserve;
}

class FitnessData {
  const FitnessData({
    required this.gym,
    required this.date,
    required this.greeting,
    required this.hasUnread,
    required this.challenge,
    required this.plans,
    required this.categories,
    required this.workouts,
  });

  final Gym gym;
  final String date, greeting;
  final bool hasUnread;
  final Challenge challenge;
  final List<Plan> plans;
  final List<Category> categories;
  final List<Workout> workouts;
}

abstract interface class FitnessRepository {
  Future<FitnessData> load();
}
