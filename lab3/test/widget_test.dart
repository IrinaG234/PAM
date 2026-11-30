import 'package:flutter_test/flutter_test.dart';
import 'package:pam_lab3/fitness_cubit.dart';
import 'package:pam_lab3/fitness_data.dart';

class UnreadableRepository extends FitnessRepository {
  @override
  Future<FitnessData> load() async =>
      throw const FormatException('Invalid JSON');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'loads the V3 catalog and combines search, filters and favorites',
    () async {
      final cubit = FitnessCubit(const FitnessRepository());
      addTearDown(cubit.close);

      expect(cubit.state, isA<FitnessLoading>());
      await cubit.load();
      expect((cubit.state as FitnessSuccess).results, hasLength(3));

      cubit.sort(WorkoutSort.duration);
      expect((cubit.state as FitnessSuccess).results.first.id, 'wp003');

      cubit.filter('boxing');
      expect(cubit.state, isA<FitnessEmpty>());
      cubit.filter('yoga');
      cubit.search(' YOGA ');
      expect((cubit.state as FitnessSuccess).results.single.id, 'wp001');

      cubit.toggleFavorite('wp001');
      cubit.showFavorites(true);
      expect((cubit.state as FitnessSuccess).results.single.id, 'wp001');
      cubit.toggleFavorite('wp001');
      expect(cubit.state, isA<FitnessEmpty>());
    },
  );

  test('publishes an error when the repository cannot read the JSON', () async {
    final cubit = FitnessCubit(UnreadableRepository());
    addTearDown(cubit.close);

    await cubit.load();

    expect(cubit.state, isA<FitnessError>());
  });
}
