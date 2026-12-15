import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:ditonton/presentation/bloc/movie_watchlist_status_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../dummy_data/dummy_objects.dart';
import 'movie_watchlist_status_bloc_test.mocks.dart';

@GenerateMocks([GetWatchListStatus, SaveWatchlist, RemoveWatchlist])
void main() {
  late MovieWatchlistStatusBloc watchlistStatusBloc;
  late MockGetWatchListStatus mockGetWatchListStatus;
  late MockSaveWatchlist mockSaveWatchlist;
  late MockRemoveWatchlist mockRemoveWatchlist;

  setUp(() {
    mockGetWatchListStatus = MockGetWatchListStatus();
    mockSaveWatchlist = MockSaveWatchlist();
    mockRemoveWatchlist = MockRemoveWatchlist();
    watchlistStatusBloc = MovieWatchlistStatusBloc(
      mockGetWatchListStatus,
      mockSaveWatchlist,
      mockRemoveWatchlist,
    );
  });

  test('initial state should be not added with empty message', () {
    expect(
      watchlistStatusBloc.state,
      MovieWatchlistStatusState(isAddedToWatchlist: false, message: ''),
    );
  });

  blocTest<MovieWatchlistStatusBloc, MovieWatchlistStatusState>(
    'Should emit added status when LoadWatchlistStatus and movie is in watchlist',
    build: () {
      when(mockGetWatchListStatus.execute(testMovieDetail.id))
          .thenAnswer((_) async => true);
      return watchlistStatusBloc;
    },
    act: (bloc) => bloc.add(LoadWatchlistStatus(testMovieDetail.id)),
    expect: () => [
      MovieWatchlistStatusState(isAddedToWatchlist: true, message: ''),
    ],
    verify: (bloc) {
      verify(mockGetWatchListStatus.execute(testMovieDetail.id));
    },
  );

  blocTest<MovieWatchlistStatusBloc, MovieWatchlistStatusState>(
    'Should emit success message then new status when AddWatchlist succeeds',
    build: () {
      when(mockSaveWatchlist.execute(testMovieDetail))
          .thenAnswer((_) async => Right('Added to Watchlist'));
      when(mockGetWatchListStatus.execute(testMovieDetail.id))
          .thenAnswer((_) async => true);
      return watchlistStatusBloc;
    },
    act: (bloc) => bloc.add(AddToWatchlist(testMovieDetail)),
    expect: () => [
      MovieWatchlistStatusState(
        isAddedToWatchlist: false,
        message: 'Added to Watchlist',
      ),
      MovieWatchlistStatusState(isAddedToWatchlist: true, message: ''),
    ],
    verify: (bloc) {
      verify(mockSaveWatchlist.execute(testMovieDetail));
      verify(mockGetWatchListStatus.execute(testMovieDetail.id));
    },
  );

  blocTest<MovieWatchlistStatusBloc, MovieWatchlistStatusState>(
    'Should emit failure message then status when AddWatchlist fails',
    build: () {
      when(mockSaveWatchlist.execute(testMovieDetail))
          .thenAnswer((_) async => Left(DatabaseFailure('Failed')));
      when(mockGetWatchListStatus.execute(testMovieDetail.id))
          .thenAnswer((_) async => false);
      return watchlistStatusBloc;
    },
    act: (bloc) => bloc.add(AddToWatchlist(testMovieDetail)),
    expect: () => [
      MovieWatchlistStatusState(isAddedToWatchlist: false, message: 'Failed'),
      MovieWatchlistStatusState(isAddedToWatchlist: false, message: ''),
    ],
  );

  blocTest<MovieWatchlistStatusBloc, MovieWatchlistStatusState>(
    'Should emit success message then new status when RemoveWatchlist succeeds',
    build: () {
      when(mockRemoveWatchlist.execute(testMovieDetail))
          .thenAnswer((_) async => Right('Removed from Watchlist'));
      when(mockGetWatchListStatus.execute(testMovieDetail.id))
          .thenAnswer((_) async => false);
      return watchlistStatusBloc;
    },
    seed: () => MovieWatchlistStatusState(isAddedToWatchlist: true),
    act: (bloc) => bloc.add(RemoveFromWatchlist(testMovieDetail)),
    expect: () => [
      MovieWatchlistStatusState(
        isAddedToWatchlist: true,
        message: 'Removed from Watchlist',
      ),
      MovieWatchlistStatusState(isAddedToWatchlist: false, message: ''),
    ],
    verify: (bloc) {
      verify(mockRemoveWatchlist.execute(testMovieDetail));
    },
  );

  blocTest<MovieWatchlistStatusBloc, MovieWatchlistStatusState>(
    'Should emit failure message then status when RemoveWatchlist fails',
    build: () {
      when(mockRemoveWatchlist.execute(testMovieDetail))
          .thenAnswer((_) async => Left(DatabaseFailure('Failed')));
      when(mockGetWatchListStatus.execute(testMovieDetail.id))
          .thenAnswer((_) async => true);
      return watchlistStatusBloc;
    },
    seed: () => MovieWatchlistStatusState(isAddedToWatchlist: true),
    act: (bloc) => bloc.add(RemoveFromWatchlist(testMovieDetail)),
    expect: () => [
      MovieWatchlistStatusState(isAddedToWatchlist: true, message: 'Failed'),
      MovieWatchlistStatusState(isAddedToWatchlist: true, message: ''),
    ],
  );
}
