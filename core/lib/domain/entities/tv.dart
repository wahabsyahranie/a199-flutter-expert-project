import 'package:equatable/equatable.dart';

class Tv extends Equatable {
  const Tv({
    this.adult,
    this.backdropPath,
    this.genreIds,
    required this.id,
    this.originCountry,
    this.originalLanguage,
    this.originalName,
    this.overview,
    this.popularity,
    this.posterPath,
    this.firstAirDate,
    this.softcore,
    this.name,
    this.voteAverage,
    this.voteCount,
  });

  const Tv.watchlist({
    required this.id,
    required this.name,
    required this.overview,
    required this.posterPath,
  }) : adult = null,
       backdropPath = null,
       genreIds = null,
       originCountry = null,
       originalLanguage = null,
       originalName = null,
       popularity = null,
       firstAirDate = null,
       softcore = null,
       voteAverage = null,
       voteCount = null;

  final bool? adult;
  final String? backdropPath;
  final List<int>? genreIds;
  final int id;
  final List<String>? originCountry;
  final String? originalLanguage;
  final String? originalName;
  final String? overview;
  final double? popularity;
  final String? posterPath;
  final String? firstAirDate;
  final bool? softcore;
  final String? name;
  final double? voteAverage;
  final int? voteCount;

  @override
  List<Object?> get props => [
    adult,
    backdropPath,
    genreIds,
    id,
    originCountry,
    originalLanguage,
    originalName,
    overview,
    popularity,
    posterPath,
    firstAirDate,
    softcore,
    name,
    voteAverage,
    voteCount,
  ];
}
