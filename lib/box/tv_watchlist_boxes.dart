import 'package:hive/hive.dart';

import '../Models/hive_database_model.dart';

class TvWatchlistBoxes {
  static Box<TvWatchlistModel> getwatchlisttv() =>
      Hive.box<TvWatchlistModel>('TvWatchlist');
}
