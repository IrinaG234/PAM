import 'dart:convert';
import 'dart:io';

import '../domain/fitness.dart';
import 'fitness_json.dart';

class HttpFitnessRepository implements FitnessRepository {
  const HttpFitnessRepository({
    this.baseUrl = 'https://test-api-jlbn.onrender.com/lab2026/v3/',
  });

  final String baseUrl;
  static const _timeout = Duration(seconds: 30);

  @override
  Future<FitnessData> load() async {
    final client = HttpClient()..connectionTimeout = _timeout;
    final base = Uri.parse(baseUrl);
    try {
      final payloads = await Future.wait([
        _readJson(client, base.resolve('feed')),
        _readJson(client, base.resolve('feed/details')),
      ], eagerError: true).timeout(_timeout);
      return fitnessFromJson(payloads[0], payloads[1]);
    } finally {
      client.close(force: true);
    }
  }

  Future<Json> _readJson(HttpClient client, Uri uri) async {
    final request = await client.getUrl(uri);
    request.headers.set(HttpHeaders.acceptHeader, 'application/json');
    final response = await request.close();

    if (response.statusCode != HttpStatus.ok) {
      throw HttpException('HTTP ${response.statusCode}', uri: uri);
    }

    return jsonDecode(await utf8.decoder.bind(response).join()) as Json;
  }
}
