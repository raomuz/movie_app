import 'package:hive/hive.dart';

part 'hive_database_model.g.dart';

@HiveType(typeId: 0)
class MoviesWatchlistModel extends HiveObject {
  @HiveField(0)
  String posterPath;
  @HiveField(1)
  String date;
  @HiveField(2)
  String originalTitle;
  @HiveField(3)
  String overView;
  @HiveField(4)
  String originalLanguage;
  @HiveField(5)
  String backdropPath;
  @HiveField(6)
  int id;
  @HiveField(7)
  double? voteAverage;
  MoviesWatchlistModel(
      {required this.posterPath,
      required this.date,
      required this.originalTitle,
      required this.overView,
      required this.originalLanguage,
      required this.backdropPath,
      required this.id,
      required this.voteAverage});
}

@HiveType(typeId: 1)
class MoviesFavoritelistModel extends HiveObject {
  @HiveField(0)
  String posterPath;
  @HiveField(1)
  String datem;
  @HiveField(2)
  String originalTitle;
  @HiveField(3)
  String overView;
  @HiveField(4)
  String orignalLanguage;
  @HiveField(5)
  String backdropPath;
  @HiveField(6)
  int id;
  @HiveField(7)
  double? votem;
  MoviesFavoritelistModel(
      {required this.posterPath,
      required this.datem,
      required this.originalTitle,
      required this.overView,
      required this.orignalLanguage,
      required this.backdropPath,
      required this.id,
      required this.votem});
}

@HiveType(typeId: 2)
class TvWatchlistModel extends HiveObject {
  @HiveField(0)
  String posterPath;
  @HiveField(1)
  String date;
  @HiveField(2)
  String originalTitle;
  @HiveField(3)
  String overView;
  @HiveField(4)
  String originalLanguage;
  @HiveField(5)
  String backdropPath;
  @HiveField(6)
  int id;
  @HiveField(7)
  double? voteAverage;
  TvWatchlistModel(
      {required this.posterPath,
      required this.date,
      required this.originalTitle,
      required this.overView,
      required this.originalLanguage,
      required this.backdropPath,
      required this.id,
      required this.voteAverage});
}

@HiveType(typeId: 3)
class TvFavoritelistModel extends HiveObject {
  @HiveField(0)
  String posterPath;
  @HiveField(1)
  String date;
  @HiveField(2)
  String originalTitle;
  @HiveField(3)
  String overView;
  @HiveField(4)
  String originalLanguage;
  @HiveField(5)
  String backdropPath;
  @HiveField(6)
  int id;
  @HiveField(7)
  double? voteAverage;
  TvFavoritelistModel(
      {required this.posterPath,
      required this.date,
      required this.originalTitle,
      required this.overView,
      required this.originalLanguage,
      required this.backdropPath,
      required this.id,
      required this.voteAverage});
}

@HiveType(typeId: 4)
class UserNameModel extends HiveObject {
  @HiveField(0)
  String? username;
  UserNameModel({required this.username});
}
