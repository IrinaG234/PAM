import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/fitness.dart';

enum WorkoutSort {
  original('Recommended'),
  title('Name A–Z'),
  duration('Shortest duration'),
  calories('Most calories');

  const WorkoutSort(this.label);
  final String label;
}

sealed class FitnessState {
  const FitnessState();
}

final class FitnessLoading extends FitnessState {
  const FitnessLoading();
}

final class FitnessError extends FitnessState {
  const FitnessError();
}

sealed class FitnessLoaded extends FitnessState {
  const FitnessLoaded(this.data, this.results, this.options);

  final FitnessData data;
  final List<Workout> results;
  final WorkoutOptions options;
}

final class FitnessSuccess extends FitnessLoaded {
  const FitnessSuccess(super.data, super.results, super.options);
}

final class FitnessEmpty extends FitnessLoaded {
  const FitnessEmpty(FitnessData data, WorkoutOptions options)
    : super(data, const [], options);
}

class WorkoutOptions {
  const WorkoutOptions({
    this.query = '',
    this.category = 'all',
    this.sort = WorkoutSort.original,
    this.favoritesOnly = false,
    this.favorites = const {},
  });

  final String query, category;
  final WorkoutSort sort;
  final bool favoritesOnly;
  final Set<String> favorites;

  WorkoutOptions copyWith({
    String? query,
    String? category,
    WorkoutSort? sort,
    bool? favoritesOnly,
    Set<String>? favorites,
  }) => WorkoutOptions(
    query: query ?? this.query,
    category: category ?? this.category,
    sort: sort ?? this.sort,
    favoritesOnly: favoritesOnly ?? this.favoritesOnly,
    favorites: favorites ?? this.favorites,
  );
}

class FitnessCubit extends Cubit<FitnessState> {
  FitnessCubit(this.repository) : super(const FitnessLoading());

  final FitnessRepository repository;

  Future<void> load() async {
    emit(const FitnessLoading());
    try {
      final data = await repository.load();
      if (!isClosed) _publish(data, const WorkoutOptions());
    } catch (error, stackTrace) {
      if (isClosed) return;
      addError(error, stackTrace);
      emit(const FitnessError());
    }
  }

  void search(String text) =>
      _update((options) => options.copyWith(query: text));
  void filter(String id) =>
      _update((options) => options.copyWith(category: id));
  void sort(WorkoutSort sort) =>
      _update((options) => options.copyWith(sort: sort));
  void showFavorites(bool enabled) =>
      _update((options) => options.copyWith(favoritesOnly: enabled));

  void toggleFavorite(String id) {
    _update((options) {
      final favorites = {...options.favorites};
      if (!favorites.remove(id)) favorites.add(id);
      return options.copyWith(favorites: Set.unmodifiable(favorites));
    });
  }

  void _update(WorkoutOptions Function(WorkoutOptions) change) {
    final current = state;
    if (current is FitnessLoaded) {
      _publish(current.data, change(current.options));
    }
  }

  void _publish(FitnessData data, WorkoutOptions options) {
    final query = options.query.trim().toLowerCase();
    final results = data.workouts
        .where(
          (workout) =>
              (options.category == 'all' ||
                  workout.category == options.category) &&
              workout.title.toLowerCase().contains(query) &&
              (!options.favoritesOnly ||
                  options.favorites.contains(workout.id)),
        )
        .toList();

    if (options.sort != WorkoutSort.original) {
      results.sort((a, b) {
        final order = switch (options.sort) {
          WorkoutSort.title => a.title.toLowerCase().compareTo(
            b.title.toLowerCase(),
          ),
          WorkoutSort.duration => a.minutes.compareTo(b.minutes),
          WorkoutSort.calories => b.calories.compareTo(a.calories),
          WorkoutSort.original => 0,
        };
        return order != 0 ? order : a.id.compareTo(b.id);
      });
    }

    emit(
      results.isEmpty
          ? FitnessEmpty(data, options)
          : FitnessSuccess(data, List.unmodifiable(results), options),
    );
  }
}
