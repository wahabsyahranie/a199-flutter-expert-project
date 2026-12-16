part of 'tv_watchlist_status_bloc.dart';

abstract class TvWatchlistStatusEvent extends Equatable {
  const TvWatchlistStatusEvent();

  @override
  List<Object> get props => [];
}

class LoadWatchlistStatus extends TvWatchlistStatusEvent {
  final int id;

  LoadWatchlistStatus(this.id);

  @override
  List<Object> get props => [id];
}

class AddToWatchlist extends TvWatchlistStatusEvent {
  final TvDetail tv;

  AddToWatchlist(this.tv);

  @override
  List<Object> get props => [tv];
}

class RemoveFromWatchlist extends TvWatchlistStatusEvent {
  final TvDetail tv;

  RemoveFromWatchlist(this.tv);

  @override
  List<Object> get props => [tv];
}
