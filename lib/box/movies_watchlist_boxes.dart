import 'package:hive/hive.dart';

import '../Models/hive_database_model.dart';

class MoviesWatchlistBoxes {
  static Box<MoviesWatchlistModel> getwachlistmovies() =>
      Hive.box<MoviesWatchlistModel>('MoviesWatchlist');
}
