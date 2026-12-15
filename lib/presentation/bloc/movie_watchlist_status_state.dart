part of 'movie_watchlist_status_bloc.dart';

class MovieWatchlistStatusState extends Equatable {
  final bool isAddedToWatchlist;
  final String message;

  const MovieWatchlistStatusState({
    this.isAddedToWatchlist = false,
    this.message = '',
  });

  @override
  List<Object> get props => [isAddedToWatchlist, message];
}
