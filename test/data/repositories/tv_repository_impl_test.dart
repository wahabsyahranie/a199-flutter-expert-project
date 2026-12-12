import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ditonton/common/exception.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/repositories/tv_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import '../../helpers/test_helper.mocks.dart';

void main() {
  late TvRepositoryImpl repository;
  late MockTvRemoteDataSource mockTvRemoteDataSource;

  setUp(() {
    mockTvRemoteDataSource = MockTvRemoteDataSource();
    repository = TvRepositoryImpl(remoteDataSource: mockTvRemoteDataSource);
  });

  const tTvModel = TvModel(
    adult: false,
    backdropPath: '/backdrop.jpg',
    genreIds: [1, 2, 3],
    id: 1,
    originCountry: ['US'],
    originalLanguage: 'en',
    originalName: 'Original Name',
    overview: 'Overview',
    popularity: 1.0,
    posterPath: '/poster.jpg',
    firstAirDate: '2020-05-05',
    softcore: false,
    name: 'Name',
    voteAverage: 1.0,
    voteCount: 1,
  );

  final tTvModelList = <TvModel>[tTvModel];

  group('Popular Tv', () {
    test(
      'should return tv list when call to data source is successful',
      () async {
        when(mockTvRemoteDataSource.getPopularTv())
            .thenAnswer((_) async => tTvModelList);

        final result = await repository.getPopularTv();

        final resultList = result.getOrElse(() => []);
        expect(resultList, testTvList);
      },
    );

    test(
      'should return Server Failure when call to data source is unsuccessful',
      () async {
        when(mockTvRemoteDataSource.getPopularTv())
            .thenThrow(ServerException());

        final result = await repository.getPopularTv();

        expect(result, Left(ServerFailure('')));
      },
    );

    test('should return connection failure when device is not connected to the internet', () async {
      when(mockTvRemoteDataSource.getPopularTv())
          .thenThrow(SocketException('Failed to connect to the network'));

      final result = await repository.getPopularTv();

      expect(
        result,
        Left(ConnectionFailure('Failed to connect to the network')),
      );
    });
  });

  group('Top Rated Tv', () {
    test(
      'should return tv list when call to data source is successful',
      () async {
        when(mockTvRemoteDataSource.getTopRatedTv())
            .thenAnswer((_) async => tTvModelList);

        final result = await repository.getTopRatedTv();

        final resultList = result.getOrElse(() => []);
        expect(resultList, testTvList);
      },
    );

    test(
      'should return Server Failure when call to data source is unsuccessful',
      () async {
        when(mockTvRemoteDataSource.getTopRatedTv())
            .thenThrow(ServerException());

        final result = await repository.getTopRatedTv();

        expect(result, Left(ServerFailure('')));
      },
    );

    test('should return connection failure when device is not connected to the internet', () async {
      when(mockTvRemoteDataSource.getTopRatedTv())
          .thenThrow(SocketException('Failed to connect to the network'));

      final result = await repository.getTopRatedTv();

      expect(
        result,
        Left(ConnectionFailure('Failed to connect to the network')),
      );
    });
  });

  group('On The Air Tv', () {
    test(
      'should return tv list when call to data source is successful',
      () async {
        when(mockTvRemoteDataSource.getOnTheAirTv())
            .thenAnswer((_) async => tTvModelList);

        final result = await repository.getOnTheAirTv();

        final resultList = result.getOrElse(() => []);
        expect(resultList, testTvList);
      },
    );

    test(
      'should return Server Failure when call to data source is unsuccessful',
      () async {
        when(mockTvRemoteDataSource.getOnTheAirTv())
            .thenThrow(ServerException());

        final result = await repository.getOnTheAirTv();

        expect(result, Left(ServerFailure('')));
      },
    );

    test('should return connection failure when device is not connected to the internet', () async {
      when(mockTvRemoteDataSource.getOnTheAirTv())
          .thenThrow(SocketException('Failed to connect to the network'));

      final result = await repository.getOnTheAirTv();

      expect(
        result,
        Left(ConnectionFailure('Failed to connect to the network')),
      );
    });
  });
}
