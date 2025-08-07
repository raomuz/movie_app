import 'package:hive/hive.dart';

import '../Models/hive_database_model.dart';

class MoviesFavoriteBoxes {
  static Box<MoviesFavoritelistModel> getfavoritemovies() =>
      Hive.box<MoviesFavoritelistModel>('MoviesFavorite');
}
