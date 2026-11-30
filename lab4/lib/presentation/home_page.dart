import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'fitness_cubit.dart';
import '../domain/fitness.dart';
import 'fitness_widgets.dart';
import 'gym_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<FitnessCubit, FitnessState>(
          builder: (context, state) => switch (state) {
            FitnessLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            FitnessError() => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Could not load fitness data.'),
                  FilledButton(
                    onPressed: context.read<FitnessCubit>().load,
                    child: const Text('Try again'),
                  ),
                ],
              ),
            ),
            FitnessLoaded() => _FitnessHome(state),
          },
        ),
      ),
    );
  }
}

class _FitnessHome extends StatelessWidget {
  const _FitnessHome(this.state);

  final FitnessLoaded state;

  @override
  Widget build(BuildContext context) {
    final data = state.data;
    final cubit = context.read<FitnessCubit>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.date, style: const TextStyle(color: Colors.black54)),
                Text(
                  data.greeting,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            Badge(
              isLabelVisible: data.hasUnread,
              child: const Icon(Icons.notifications_none_outlined),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _ChallengeCard(data.challenge),
        const SectionTitle('Featured Plan'),
        SizedBox(
          height: 145,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: data.plans.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) => _PlanCard(data.plans[index]),
          ),
        ),
        const SectionTitle('Workout Programs'),
        Row(
          children: [
            Expanded(
              child: TextField(
                onChanged: cubit.search,
                decoration: const InputDecoration(
                  hintText: 'Search workouts',
                  prefixIcon: Icon(Icons.search),
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 4),
            PopupMenuButton<WorkoutSort>(
              tooltip: 'Sort workouts',
              initialValue: state.options.sort,
              icon: const Icon(Icons.sort),
              onSelected: cubit.sort,
              itemBuilder: (_) => [
                for (final sort in WorkoutSort.values)
                  PopupMenuItem(value: sort, child: Text(sort.label)),
              ],
            ),
            IconButton(
              tooltip: state.options.favoritesOnly
                  ? 'Show all workouts'
                  : 'Show favorites',
              isSelected: state.options.favoritesOnly,
              icon: const Icon(Icons.favorite_border),
              selectedIcon: const Icon(Icons.favorite, color: fitnessGreen),
              onPressed: () =>
                  cubit.showFavorites(!state.options.favoritesOnly),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final category in data.categories)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category.label),
                    selected: state.options.category == category.id,
                    selectedColor: const Color(0xffc2f2d2),
                    onSelected: (_) => cubit.filter(category.id),
                  ),
                ),
            ],
          ),
        ),
        if (state is FitnessEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: Text(
                state.options.favoritesOnly
                    ? 'No matching favorites.'
                    : 'No workouts match your search or filter.',
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 230,
              mainAxisExtent: 155,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: state.results.length,
            itemBuilder: (context, index) {
              final workout = state.results[index];
              return _WorkoutCard(
                workout: workout,
                isFavorite: state.options.favorites.contains(workout.id),
                onFavorite: () => cubit.toggleFavorite(workout.id),
              );
            },
          ),
        const SectionTitle('Gym'),
        Card(
          child: ListTile(
            leading: const Icon(Icons.fitness_center),
            title: Text(data.gym.name),
            subtitle: Text(data.gym.location),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => GymPage(gym: data.gym)),
            ),
          ),
        ),
      ],
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  const _ChallengeCard(this.challenge);

  final Challenge challenge;

  @override
  Widget build(BuildContext context) {
    final progress = challenge.total > 0
        ? (challenge.completed / challenge.total).clamp(0.0, 1.0).toDouble()
        : 0.0;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff101115),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  challenge.title,
                  style: const TextStyle(color: Colors.white70),
                ),
                Text(
                  challenge.activity,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox.square(
            dimension: 50,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: CircularProgressIndicator(
                    value: progress,
                    color: fitnessGreen,
                    backgroundColor: Colors.white24,
                  ),
                ),
                Text(
                  '${challenge.completed}/${challenge.total}',
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard(this.plan);

  final Plan plan;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 285,
      child: PhotoCard(
        url: plan.imageUrl,
        asset: plan.id == 'fp001' ? 'gym_main.jpg' : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                plan.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(
                '${plan.duration}  •  ${plan.frequency}',
                style: const TextStyle(color: Colors.white70),
              ),
              const Spacer(),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: fitnessGreen,
                  foregroundColor: Colors.black,
                ),
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(plan.title),
                    content: Text('${plan.duration} • ${plan.frequency}'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                ),
                child: Text(plan.action),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WorkoutCard extends StatelessWidget {
  const _WorkoutCard({
    required this.workout,
    required this.isFavorite,
    required this.onFavorite,
  });

  final Workout workout;
  final bool isFavorite;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    final asset = switch (workout.id) {
      'wp001' => 'yoga.jpg',
      'wp002' => 'arm_strength.jpg',
      _ => null,
    };
    return PhotoCard(
      url: workout.imageUrl,
      asset: asset,
      child: Stack(
        children: [
          Positioned(
            top: 2,
            right: 2,
            child: IconButton(
              tooltip: isFavorite
                  ? 'Remove from favorites'
                  : 'Add to favorites',
              color: isFavorite ? fitnessGreen : Colors.white,
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
              onPressed: onFavorite,
            ),
          ),
          if (workout.isPro)
            Positioned(
              top: 12,
              left: 10,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color(0xffdcfce7),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  child: Text('Pro', style: TextStyle(fontSize: 11)),
                ),
              ),
            ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  workout.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${workout.calories} kcal  •  ${workout.minutes} min',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
