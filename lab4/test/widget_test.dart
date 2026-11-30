import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pam_lab4/data/http_fitness_repository.dart';
import 'package:pam_lab4/presentation/fitness_cubit.dart';
import 'package:pam_lab4/domain/fitness.dart';

class UnreadableRepository implements FitnessRepository {
  @override
  Future<FitnessData> load() async =>
      throw const FormatException('Invalid JSON');
}

void main() {
  test(
    'loads the V3 catalog and combines search, filters and favorites',
    () async {
      final fixture = jsonDecode(
        File('test/fixtures/fitness.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => server.close(force: true));
      final paths = <String>{};
      server.listen((request) async {
        final path = request.uri.path;
        paths.add(path);
        expect(request.method, 'GET');
        expect(request.headers.value('accept'), 'application/json');
        final payload = switch (path) {
          '/lab2026/v3/feed' => fixture['fitnessHomePage'],
          '/lab2026/v3/feed/details' => fixture['fitnessGymDetailsPage'],
          _ => null,
        };
        request.response.statusCode = payload == null ? 404 : 200;
        request.response.headers.contentType = ContentType.json;
        request.response.write(jsonEncode(payload));
        await request.response.close();
      });
      final cubit = FitnessCubit(
        HttpFitnessRepository(
          baseUrl: 'http://127.0.0.1:${server.port}/lab2026/v3/',
        ),
      );
      addTearDown(cubit.close);

      expect(cubit.state, isA<FitnessLoading>());
      await cubit.load();
      final state = cubit.state as FitnessSuccess;
      expect(state.results, hasLength(3));
      expect(state.data.gym.name, 'Mid City Gym Training');
      expect(paths, {'/lab2026/v3/feed', '/lab2026/v3/feed/details'});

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
