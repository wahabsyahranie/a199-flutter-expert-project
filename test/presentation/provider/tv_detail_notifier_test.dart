import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_tv_detail.dart';
import 'package:ditonton/domain/usecases/get_tv_recommendations.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';
import 'package:ditonton/presentation/provider/tv_detail_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import 'tv_detail_notifier_test.mocks.dart';

@GenerateMocks([
  GetTvDetail,
  GetTvRecommendations,
  GetWatchlistTvStatus,
  SaveWatchlistTv,
  RemoveWatchlistTv,
])
void main() {
  late TvDetailNotifier provider;
  late MockGetTvDetail mockGetTvDetail;
  late MockGetTvRecommendations mockGetTvRecommendations;
  late MockGetWatchlistTvStatus mockGetWatchlistTvStatus;
  late MockSaveWatchlistTv mockSaveWatchlistTv;
  late MockRemoveWatchlistTv mockRemoveWatchlistTv;
  late int listenerCallCount;

  const tId = 1;

  setUp(() {
    listenerCallCount = 0;
    mockGetTvDetail = MockGetTvDetail();
    mockGetTvRecommendations = MockGetTvRecommendations();
    mockGetWatchlistTvStatus = MockGetWatchlistTvStatus();
    mockSaveWatchlistTv = MockSaveWatchlistTv();
    mockRemoveWatchlistTv = MockRemoveWatchlistTv();
    provider =
        TvDetailNotifier(
          getTvDetail: mockGetTvDetail,
          getTvRecommendations: mockGetTvRecommendations,
          getWatchlistTvStatus: mockGetWatchlistTvStatus,
          saveWatchlistTv: mockSaveWatchlistTv,
          removeWatchlistTv: mockRemoveWatchlistTv,
        )..addListener(() {
          listenerCallCount++;
        });
  });

  void arrangeUsecase() {
    when(mockGetTvDetail.execute(tId))
        .thenAnswer((_) async => Right(testTvDetail));
    when(mockGetTvRecommendations.execute(tId))
        .thenAnswer((_) async => Right(testTvList));
  }

  group('Get tv detail', () {
    test('should get data from the usecase', () async {
      arrangeUsecase();

      await provider.fetchTvDetail(tId);

      verify(mockGetTvDetail.execute(tId));
      verify(mockGetTvRecommendations.execute(tId));
    });

    test('should change state to Loading when usecase is called', () {
      arrangeUsecase();

      provider.fetchTvDetail(tId);

      expect(provider.tvDetailState, RequestState.Loading);
      expect(listenerCallCount, 1);
    });

    test(
      'should change tv detail data when data is gotten successfully',
      () async {
        arrangeUsecase();

        await provider.fetchTvDetail(tId);

        expect(provider.tvDetailState, RequestState.Loaded);
        expect(provider.tvDetail, testTvDetail);
        expect(listenerCallCount, 3);
      },
    );

    test(
      'should change recommendations when data is gotten successfully',
      () async {
        arrangeUsecase();

        await provider.fetchTvDetail(tId);

        expect(provider.recommendationState, RequestState.Loaded);
        expect(provider.tvRecommendations, testTvList);
      },
    );
  });

  group('Get tv recommendations', () {
    test('should update recommendation state to error when it fails', () async {
      when(mockGetTvDetail.execute(tId))
          .thenAnswer((_) async => Right(testTvDetail));
      when(mockGetTvRecommendations.execute(tId))
          .thenAnswer((_) async => Left(ServerFailure('Failed')));

      await provider.fetchTvDetail(tId);

      expect(provider.tvDetailState, RequestState.Loaded);
      expect(provider.recommendationState, RequestState.Error);
      expect(provider.message, 'Failed');
    });

    test('should return error when detail data is unsuccessful', () async {
      when(mockGetTvDetail.execute(tId))
          .thenAnswer((_) async => Left(ServerFailure('Server Failure')));
      when(mockGetTvRecommendations.execute(tId))
          .thenAnswer((_) async => Right(testTvList));

      await provider.fetchTvDetail(tId);

      expect(provider.tvDetailState, RequestState.Error);
      expect(provider.message, 'Server Failure');
      expect(listenerCallCount, 2);
    });
  });
}
