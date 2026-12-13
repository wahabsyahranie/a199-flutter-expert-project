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
  late MockTvLocalDataSource mockTvLocalDataSource;

  setUp(() {
    mockTvRemoteDataSource = MockTvRemoteDataSource();
    mockTvLocalDataSource = MockTvLocalDataSource();
    repository = TvRepositoryImpl(
      remoteDataSource: mockTvRemoteDataSource,
      localDataSource: mockTvLocalDataSource,
    );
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

  group('Get Tv Detail', () {
    const tId = 1;

    test(
      'should return Tv data when the call to data source is successful',
      () async {
        when(mockTvRemoteDataSource.getTvDetail(tId))
            .thenAnswer((_) async => testTvDetailResponse);

        final result = await repository.getTvDetail(tId);

        verify(mockTvRemoteDataSource.getTvDetail(tId));
        expect(result, equals(Right(testTvDetail)));
      },
    );

    test('should return Server Failure when the call to data source is unsuccessful', () async {
      when(mockTvRemoteDataSource.getTvDetail(tId))
          .thenThrow(ServerException());

      final result = await repository.getTvDetail(tId);

      verify(mockTvRemoteDataSource.getTvDetail(tId));
      expect(result, equals(Left(ServerFailure(''))));
    });

    test('should return connection failure when the device is not connected to internet', () async {
      when(mockTvRemoteDataSource.getTvDetail(tId))
          .thenThrow(SocketException('Failed to connect to the network'));

      final result = await repository.getTvDetail(tId);

      verify(mockTvRemoteDataSource.getTvDetail(tId));
      expect(
        result,
        equals(Left(ConnectionFailure('Failed to connect to the network'))),
      );
    });
  });

  group('Get Tv Recommendations', () {
    const tId = 1;

    test('should return data (tv list) when the call is successful', () async {
      when(mockTvRemoteDataSource.getTvRecommendations(tId))
          .thenAnswer((_) async => tTvModelList);

      final result = await repository.getTvRecommendations(tId);

      verify(mockTvRemoteDataSource.getTvRecommendations(tId));
      final resultList = result.getOrElse(() => []);
      expect(resultList, testTvList);
    });

    test(
      'should return server failure when call to data source is unsuccessful',
      () async {
        when(mockTvRemoteDataSource.getTvRecommendations(tId))
            .thenThrow(ServerException());

        final result = await repository.getTvRecommendations(tId);

        verify(mockTvRemoteDataSource.getTvRecommendations(tId));
        expect(result, equals(Left(ServerFailure(''))));
      },
    );

    test('should return connection failure when the device is not connected to internet', () async {
      when(mockTvRemoteDataSource.getTvRecommendations(tId))
          .thenThrow(SocketException('Failed to connect to the network'));

      final result = await repository.getTvRecommendations(tId);

      verify(mockTvRemoteDataSource.getTvRecommendations(tId));
      expect(
        result,
        equals(Left(ConnectionFailure('Failed to connect to the network'))),
      );
    });
  });

  group('Search Tv', () {
    const tQuery = 'Spiderman';

    test('should return data (tv list) when the call is succesfull', () async {
      when(mockTvRemoteDataSource.searchTv(tQuery))
          .thenAnswer((_) async => tTvModelList);

      final result = await repository.searchTv(tQuery);

      verify(mockTvRemoteDataSource.searchTv(tQuery));
      final resultList = result.getOrElse(() => []);
      expect(resultList, testTvList);
    });

    test(
      'should return server failure when call to data source is unsuccessful',
      () async {
        when(mockTvRemoteDataSource.searchTv(tQuery))
            .thenThrow(ServerException());

        final result = await repository.searchTv(tQuery);

        verify(mockTvRemoteDataSource.searchTv(tQuery));
        expect(result, equals(Left(ServerFailure(''))));
      },
    );

    test('should return connection failure when the device is not connected to internet', () async {
      when(mockTvRemoteDataSource.searchTv(tQuery))
          .thenThrow(SocketException('Failed to connect to the network'));

      final result = await repository.searchTv(tQuery);

      verify(mockTvRemoteDataSource.searchTv(tQuery));
      expect(
        result,
        equals(Left(ConnectionFailure('Failed to connect to the network'))),
      );
    });
  });
}
