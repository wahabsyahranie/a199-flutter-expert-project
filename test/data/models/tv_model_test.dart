import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const tTvModel = TvModel(
    adult: false,
    backdropPath: 'backdropPath',
    genreIds: [1, 2, 3],
    id: 1,
    originCountry: ['originCountry'],
    originalLanguage: 'originalLanguage',
    originalName: 'originalName',
    overview: 'overview',
    popularity: 200,
    posterPath: 'posterPath',
    firstAirDate: 'firstAirDate',
    softcore: false,
    name: 'name',
    voteAverage: 7.595,
    voteCount: 4445,
  );

  const tTv = Tv(
    adult: false,
    backdropPath: 'backdropPath',
    genreIds: [1, 2, 3],
    id: 1,
    originCountry: ['originCountry'],
    originalLanguage: 'originalLanguage',
    originalName: 'originalName',
    overview: 'overview',
    popularity: 200,
    posterPath: 'posterPath',
    firstAirDate: 'firstAirDate',
    softcore: false,
    name: 'name',
    voteAverage: 7.595,
    voteCount: 4445,
  );

  test('should be a subclass of Tv entity', () async {
    final result = tTvModel.toEntity();

    expect(result, tTv);
  });
}
