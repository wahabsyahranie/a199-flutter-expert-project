import 'dart:convert';

import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/models/tv_response.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../json_reader.dart';

void main() {
  const tTvModel = TvModel(
    adult: false,
    backdropPath: "/backdrop.jpg",
    genreIds: [1, 2, 3],
    id: 1,
    originCountry: ["US"],
    originalLanguage: 'en',
    originalName: 'Original Name',
    overview: "Overview",
    popularity: 1.0,
    posterPath: "/poster.jpg",
    firstAirDate: "2020-05-05",
    softcore: false,
    name: "Name",
    voteAverage: 1.0,
    voteCount: 1,
  );

  final tTvResponse = TvResponse(tvList: const [tTvModel]);

  group('fromJson', () {
    test('should return a valid model from JSON', () async {
      final Map<String, dynamic> jsonMap = json.decode(
        readJson('dummy_data/tv_popular.json'),
      );

      final result = TvResponse.fromJson(jsonMap);

      expect(result, tTvResponse);
    });
  });

  group('toJson', () {
    test('should return a JSON map containing proper data', () async {
      final result = tTvResponse.toJson();

      final expectedJsonMap = {
        "results": [
          {
            "adult": false,
            "backdrop_path": "/backdrop.jpg",
            "genre_ids": [1, 2, 3],
            "id": 1,
            "origin_country": ["US"],
            "original_language": "en",
            "original_name": "Original Name",
            "overview": "Overview",
            "popularity": 1.0,
            "poster_path": "/poster.jpg",
            "first_air_date": "2020-05-05",
            "softcore": false,
            "name": "Name",
            "vote_average": 1.0,
            "vote_count": 1,
          },
        ],
      };

      expect(result, expectedJsonMap);
    });
  });
}
