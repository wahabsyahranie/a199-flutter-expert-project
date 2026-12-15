part of 'movie_recommendation_bloc.dart';

abstract class MovieRecommendationEvent extends Equatable {
  const MovieRecommendationEvent();

  @override
  List<Object> get props => [];
}

class FetchMovieRecommendations extends MovieRecommendationEvent {
  final int id;

  FetchMovieRecommendations(this.id);

  @override
  List<Object> get props => [id];
}
