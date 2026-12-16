import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';
import 'package:ditonton/presentation/bloc/tv_watchlist_status_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import 'tv_watchlist_status_bloc_test.mocks.dart';

@GenerateMocks([GetWatchlistTvStatus, SaveWatchlistTv, RemoveWatchlistTv])
void main() {
  late TvWatchlistStatusBloc tvWatchlistStatusBloc;
  late MockGetWatchlistTvStatus mockGetWatchlistTvStatus;
  late MockSaveWatchlistTv mockSaveWatchlistTv;
  late MockRemoveWatchlistTv mockRemoveWatchlistTv;

  setUp(() {
    mockGetWatchlistTvStatus = MockGetWatchlistTvStatus();
    mockSaveWatchlistTv = MockSaveWatchlistTv();
    mockRemoveWatchlistTv = MockRemoveWatchlistTv();
    tvWatchlistStatusBloc = TvWatchlistStatusBloc(
      mockGetWatchlistTvStatus,
      mockSaveWatchlistTv,
      mockRemoveWatchlistTv,
    );
  });

  test('initial state should be not added with empty message', () {
    expect(
      tvWatchlistStatusBloc.state,
      TvWatchlistStatusState(isAddedToWatchlist: false, message: ''),
    );
  });

  blocTest<TvWatchlistStatusBloc, TvWatchlistStatusState>(
    'Should emit added status when LoadWatchlistStatus and movie is in watchlist',
    build: () {
      when(mockGetWatchlistTvStatus.execute(testTvDetail.id))
          .thenAnswer((_) async => true);
      return tvWatchlistStatusBloc;
    },
    act: (bloc) => bloc.add(LoadWatchlistStatus(testTvDetail.id)),
    expect: () => [
      TvWatchlistStatusState(isAddedToWatchlist: true, message: ''),
    ],
    verify: (bloc) {
      verify(mockGetWatchlistTvStatus.execute(testMovieDetail.id));
    },
  );

  blocTest<TvWatchlistStatusBloc, TvWatchlistStatusState>(
    'Should emit success message then new status when AddWatchlist succeeds',
    build: () {
      when(mockSaveWatchlistTv.execute(testTvDetail))
          .thenAnswer((_) async => Right('Added to Watchlist'));
      when(mockGetWatchlistTvStatus.execute(testTvDetail.id))
          .thenAnswer((_) async => true);
      return tvWatchlistStatusBloc;
    },
    act: (bloc) => bloc.add(AddToWatchlist(testTvDetail)),
    expect: () => [
      TvWatchlistStatusState(
        isAddedToWatchlist: false,
        message: 'Added to Watchlist',
      ),
      TvWatchlistStatusState(isAddedToWatchlist: true, message: ''),
    ],
    verify: (bloc) {
      verify(mockSaveWatchlistTv.execute(testTvDetail));
      verify(mockGetWatchlistTvStatus.execute(testTvDetail.id));
    },
  );

  blocTest<TvWatchlistStatusBloc, TvWatchlistStatusState>(
    'Should emit failure message then status when AddWatchlist fails',
    build: () {
      when(mockSaveWatchlistTv.execute(testTvDetail))
          .thenAnswer((_) async => Left(DatabaseFailure('Failed')));
      when(mockGetWatchlistTvStatus.execute(testMovieDetail.id))
          .thenAnswer((_) async => false);
      return tvWatchlistStatusBloc;
    },
    act: (bloc) => bloc.add(AddToWatchlist(testTvDetail)),
    expect: () => [
      TvWatchlistStatusState(isAddedToWatchlist: false, message: 'Failed'),
      TvWatchlistStatusState(isAddedToWatchlist: false, message: ''),
    ],
  );

  blocTest<TvWatchlistStatusBloc, TvWatchlistStatusState>(
    'Should emit success message then new status when RemoveWatchlist succeeds',
    build: () {
      when(mockRemoveWatchlistTv.execute(testTvDetail))
          .thenAnswer((_) async => Right('Removed from Watchlist'));
      when(mockGetWatchlistTvStatus.execute(testTvDetail.id))
          .thenAnswer((_) async => false);
      return tvWatchlistStatusBloc;
    },
    seed: () => TvWatchlistStatusState(isAddedToWatchlist: true),
    act: (bloc) => bloc.add(RemoveFromWatchlist(testTvDetail)),
    expect: () => [
      TvWatchlistStatusState(
        isAddedToWatchlist: true,
        message: 'Removed from Watchlist',
      ),
      TvWatchlistStatusState(isAddedToWatchlist: false, message: ''),
    ],
    verify: (bloc) {
      verify(mockRemoveWatchlistTv.execute(testTvDetail));
    },
  );

  blocTest<TvWatchlistStatusBloc, TvWatchlistStatusState>(
    'Should emit failure message then status when RemoveWatchlist fails',
    build: () {
      when(mockRemoveWatchlistTv.execute(testTvDetail))
          .thenAnswer((_) async => Left(DatabaseFailure('Failed')));
      when(mockGetWatchlistTvStatus.execute(testTvDetail.id))
          .thenAnswer((_) async => true);
      return tvWatchlistStatusBloc;
    },
    seed: () => TvWatchlistStatusState(isAddedToWatchlist: true),
    act: (bloc) => bloc.add(RemoveFromWatchlist(testTvDetail)),
    expect: () => [
      TvWatchlistStatusState(isAddedToWatchlist: true, message: 'Failed'),
      TvWatchlistStatusState(isAddedToWatchlist: true, message: ''),
    ],
  );
}
