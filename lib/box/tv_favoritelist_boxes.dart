import 'package:hive/hive.dart';

import '../Models/hive_database_model.dart';

class TvFavoriteBoxes {
  static Box<TvFavoritelistModel> getfavoritetv() =>
      Hive.box<TvFavoritelistModel>('TvFavoritelist');
}
