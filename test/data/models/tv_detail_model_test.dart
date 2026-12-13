import 'dart:convert';

import 'package:ditonton/data/models/tv_detail_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../json_reader.dart';

void main() {
  group('fromJson', () {
    test('should return a valid model from JSON', () async {
      final Map<String, dynamic> jsonMap = json.decode(
        readJson('dummy_data/tv_detail.json'),
      );

      final result = TvDetailResponse.fromJson(jsonMap);

      expect(result, testTvDetailResponse);
    });
  });

  group('toJson', () {
    test('should return a JSON map containing proper data', () async {
      final result = testTvDetailResponse.toJson();

      final expectedJsonMap = {
        'adult': false,
        'backdrop_path': '/backdrop.jpg',
        'first_air_date': '2020-05-05',
        'genres': [
          {'id': 1, 'name': 'Action'},
        ],
        'homepage': 'https://example.com',
        'id': 1,
        'in_production': true,
        'last_air_date': '2021-05-05',
        'name': 'Name',
        'number_of_episodes': 10,
        'number_of_seasons': 2,
        'original_language': 'en',
        'original_name': 'Original Name',
        'overview': 'Overview',
        'popularity': 1.0,
        'poster_path': '/poster.jpg',
        'status': 'Returning Series',
        'tagline': 'Tagline',
        'type': 'Scripted',
        'vote_average': 1.0,
        'vote_count': 1,
      };

      expect(result, expectedJsonMap);
    });
  });

  group('toEntity', () {
    test('should return a TvDetail entity with the same data', () async {
      final result = testTvDetailResponse.toEntity();

      expect(result, testTvDetail);
    });
  });
}
