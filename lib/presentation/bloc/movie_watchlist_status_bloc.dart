import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'movie_watchlist_status_event.dart';
part 'movie_watchlist_status_state.dart';

class MovieWatchlistStatusBloc
    extends Bloc<MovieWatchlistStatusEvent, MovieWatchlistStatusState> {
  static const watchlistAddSuccessMessage = 'Added to Watchlist';
  static const watchlistRemoveSuccessMessage = 'Removed from Watchlist';

  final GetWatchListStatus _getWatchListStatus;
  final SaveWatchlist _saveWatchlist;
  final RemoveWatchlist _removeWatchlist;

  MovieWatchlistStatusBloc(
    this._getWatchListStatus,
    this._saveWatchlist,
    this._removeWatchlist,
  ) : super(const MovieWatchlistStatusState()) {
    on<LoadWatchlistStatus>((event, emit) async {
      final status = await _getWatchListStatus.execute(event.id);

      emit(MovieWatchlistStatusState(isAddedToWatchlist: status));
    });

    on<AddToWatchlist>((event, emit) async {
      final result = await _saveWatchlist.execute(event.movie);
      final message = result.fold(
        (failure) => failure.message,
        (successMessage) => successMessage,
      );

      emit(
        MovieWatchlistStatusState(
          isAddedToWatchlist: state.isAddedToWatchlist,
          message: message,
        ),
      );

      final status = await _getWatchListStatus.execute(event.movie.id);

      emit(MovieWatchlistStatusState(isAddedToWatchlist: status));
    });

    on<RemoveFromWatchlist>((event, emit) async {
      final result = await _removeWatchlist.execute(event.movie);
      final message = result.fold(
        (failure) => failure.message,
        (successMessage) => successMessage,
      );

      emit(
        MovieWatchlistStatusState(
          isAddedToWatchlist: state.isAddedToWatchlist,
          message: message,
        ),
      );

      final status = await _getWatchListStatus.execute(event.movie.id);

      emit(MovieWatchlistStatusState(isAddedToWatchlist: status));
    });
  }
}
