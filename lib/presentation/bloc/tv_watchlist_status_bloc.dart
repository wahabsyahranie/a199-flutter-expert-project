import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/domain/usecases/get_watchlist_tv_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'tv_watchlist_status_event.dart';
part 'tv_watchlist_status_state.dart';

class TvWatchlistStatusBloc
    extends Bloc<TvWatchlistStatusEvent, TvWatchlistStatusState> {
  static const watchlistAddSuccessMessage = 'Added to Watchlist';
  static const watchlistRemoveSuccessMessage = 'Removed from Watchlist';

  final GetWatchlistTvStatus _getWatchListStatus;
  final SaveWatchlistTv _saveWatchlist;
  final RemoveWatchlistTv _removeWatchlist;

  TvWatchlistStatusBloc(
    this._getWatchListStatus,
    this._saveWatchlist,
    this._removeWatchlist,
  ) : super(const TvWatchlistStatusState()) {
    on<LoadWatchlistStatus>((event, emit) async {
      final status = await _getWatchListStatus.execute(event.id);

      emit(TvWatchlistStatusState(isAddedToWatchlist: status));
    });

    on<AddToWatchlist>((event, emit) async {
      final result = await _saveWatchlist.execute(event.tv);
      final message = result.fold(
        (failure) => failure.message,
        (successMessage) => successMessage,
      );

      emit(
        TvWatchlistStatusState(
          isAddedToWatchlist: state.isAddedToWatchlist,
          message: message,
        ),
      );

      final status = await _getWatchListStatus.execute(event.tv.id);

      emit(TvWatchlistStatusState(isAddedToWatchlist: status));
    });

    on<RemoveFromWatchlist>((event, emit) async {
      final result = await _removeWatchlist.execute(event.tv);
      final message = result.fold(
        (failure) => failure.message,
        (successMessage) => successMessage,
      );

      emit(
        TvWatchlistStatusState(
          isAddedToWatchlist: state.isAddedToWatchlist,
          message: message,
        ),
      );

      final status = await _getWatchListStatus.execute(event.tv.id);

      emit(TvWatchlistStatusState(isAddedToWatchlist: status));
    });
  }
}
