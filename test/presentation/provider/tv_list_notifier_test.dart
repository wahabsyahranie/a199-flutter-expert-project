import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_on_the_air_tv.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import 'popular_tv_notifier_test.mocks.dart';
import 'tv_list_notifier_test.mocks.dart' hide MockGetPopularTv;

@GenerateMocks([GetOnTheAirTv, GetPopularTv, GetTopRatedTv])
void main() {
  late TvListNotifier provider;
  late MockGetOnTheAirTv mockGetOnTheAirTv;
  late MockGetPopularTv mockGetPopularTv;
  late MockGetTopRatedTv mockGetTopRatedTv;
  late int listenerCallCount;

  setUp(() {
    listenerCallCount = 0;
    mockGetOnTheAirTv = MockGetOnTheAirTv();
    mockGetPopularTv = MockGetPopularTv();
    mockGetTopRatedTv = MockGetTopRatedTv();
    provider =
        TvListNotifier(
          getOnTheAirTv: mockGetOnTheAirTv,
          getPopularTv: mockGetPopularTv,
          getTopRatedTv: mockGetTopRatedTv,
        )..addListener(() {
          listenerCallCount += 1;
        });
  });

  group('on the air tv', () {
    test('initialState should be Empty', () {
      expect(provider.onTheAirState, equals(RequestState.Empty));
    });

    test('Should get data from the usecase', () async {
      when(mockGetOnTheAirTv.execute())
          .thenAnswer((_) async => Right(testTvList));

      provider.fetchOnTheAirTv();

      verify(mockGetOnTheAirTv.execute());
    });

    test('Should change state to Loading when usecase is called', () {
      when(mockGetOnTheAirTv.execute())
          .thenAnswer((_) async => Right(testTvList));

      provider.fetchOnTheAirTv();

      expect(provider.onTheAirState, RequestState.Loading);
    });

    test('Should change tv data when data is gotten successfully', () async {
      when(mockGetOnTheAirTv.execute())
          .thenAnswer((_) async => Right(testTvList));

      await provider.fetchOnTheAirTv();

      expect(provider.onTheAirState, RequestState.Loaded);
      expect(provider.onTheAirTv, testTvList);
      expect(listenerCallCount, 2);
    });

    test('Should return error when data is unsuccessful', () async {
      when(mockGetOnTheAirTv.execute())
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));

      await provider.fetchOnTheAirTv();

      expect(provider.onTheAirState, RequestState.Error);
      expect(provider.message, 'Server Failure');
      expect(listenerCallCount, 2);
    });
  });

  group('popular tv', () {
    test('initialState should be Empty', () {
      expect(provider.popularState, equals(RequestState.Empty));
    });

    test('Should get data from the usecase', () async {
      when(mockGetPopularTv.execute())
          .thenAnswer((_) async => Right(testTvList));

      provider.fetchPopularTv();

      verify(mockGetPopularTv.execute());
    });

    test('Should change state to Loading when usecase is called', () {
      when(mockGetPopularTv.execute())
          .thenAnswer((_) async => Right(testTvList));

      provider.fetchPopularTv();

      expect(provider.popularState, RequestState.Loading);
    });

    test('Should change tv data when data is gotten successfully', () async {
      when(mockGetPopularTv.execute())
          .thenAnswer((_) async => Right(testTvList));

      await provider.fetchPopularTv();

      expect(provider.popularState, RequestState.Loaded);
      expect(provider.popularTv, testTvList);
      expect(listenerCallCount, 2);
    });

    test('Should return error when data is unsuccessful', () async {
      when(mockGetPopularTv.execute())
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));

      await provider.fetchPopularTv();

      expect(provider.popularState, RequestState.Error);
      expect(provider.message, 'Server Failure');
      expect(listenerCallCount, 2);
    });
  });

  group('top rated tv', () {
    test('initialState should be Empty', () {
      expect(provider.topRatedState, equals(RequestState.Empty));
    });

    test('Should get data from the usecase', () async {
      when(mockGetTopRatedTv.execute())
          .thenAnswer((_) async => Right(testTvList));

      provider.fetchTopRatedTv();

      verify(mockGetTopRatedTv.execute());
    });

    test('Should change state to Loading when usecase is called', () {
      when(mockGetTopRatedTv.execute())
          .thenAnswer((_) async => Right(testTvList));

      provider.fetchTopRatedTv();

      expect(provider.topRatedState, RequestState.Loading);
    });

    test('Should change tv data when data is gotten successfully', () async {
      when(mockGetTopRatedTv.execute())
          .thenAnswer((_) async => Right(testTvList));

      await provider.fetchTopRatedTv();

      expect(provider.topRatedState, RequestState.Loaded);
      expect(provider.topRatedTv, testTvList);
      expect(listenerCallCount, 2);
    });

    test('Should return error when data is unsuccessful', () async {
      when(mockGetTopRatedTv.execute())
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));

      await provider.fetchTopRatedTv();

      expect(provider.topRatedState, RequestState.Error);
      expect(provider.message, 'Server Failure');
      expect(listenerCallCount, 2);
    });
  });

}
