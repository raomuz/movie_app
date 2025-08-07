// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_database_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MoviesWatchlistModelAdapter extends TypeAdapter<MoviesWatchlistModel> {
  @override
  final int typeId = 0;

  @override
  MoviesWatchlistModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MoviesWatchlistModel(
      posterPath: fields[0] as String,
      date: fields[1] as String,
      originalTitle: fields[2] as String,
      overView: fields[3] as String,
      originalLanguage: fields[4] as String,
      backdropPath: fields[5] as String,
      id: fields[6] as int,
      voteAverage: fields[7] as double?,
    );
  }

  @override
  void write(BinaryWriter writer, MoviesWatchlistModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.posterPath)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.originalTitle)
      ..writeByte(3)
      ..write(obj.overView)
      ..writeByte(4)
      ..write(obj.originalLanguage)
      ..writeByte(5)
      ..write(obj.backdropPath)
      ..writeByte(6)
      ..write(obj.id)
      ..writeByte(7)
      ..write(obj.voteAverage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MoviesWatchlistModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class MoviesFavoritelistModelAdapter
    extends TypeAdapter<MoviesFavoritelistModel> {
  @override
  final int typeId = 1;

  @override
  MoviesFavoritelistModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MoviesFavoritelistModel(
      posterPath: fields[0] as String,
      datem: fields[1] as String,
      originalTitle: fields[2] as String,
      overView: fields[3] as String,
      orignalLanguage: fields[4] as String,
      backdropPath: fields[5] as String,
      id: fields[6] as int,
      votem: fields[7] as double?,
    );
  }

  @override
  void write(BinaryWriter writer, MoviesFavoritelistModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.posterPath)
      ..writeByte(1)
      ..write(obj.datem)
      ..writeByte(2)
      ..write(obj.originalTitle)
      ..writeByte(3)
      ..write(obj.overView)
      ..writeByte(4)
      ..write(obj.orignalLanguage)
      ..writeByte(5)
      ..write(obj.backdropPath)
      ..writeByte(6)
      ..write(obj.id)
      ..writeByte(7)
      ..write(obj.votem);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MoviesFavoritelistModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TvWatchlistModelAdapter extends TypeAdapter<TvWatchlistModel> {
  @override
  final int typeId = 2;

  @override
  TvWatchlistModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TvWatchlistModel(
      posterPath: fields[0] as String,
      date: fields[1] as String,
      originalTitle: fields[2] as String,
      overView: fields[3] as String,
      originalLanguage: fields[4] as String,
      backdropPath: fields[5] as String,
      id: fields[6] as int,
      voteAverage: fields[7] as double?,
    );
  }

  @override
  void write(BinaryWriter writer, TvWatchlistModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.posterPath)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.originalTitle)
      ..writeByte(3)
      ..write(obj.overView)
      ..writeByte(4)
      ..write(obj.originalLanguage)
      ..writeByte(5)
      ..write(obj.backdropPath)
      ..writeByte(6)
      ..write(obj.id)
      ..writeByte(7)
      ..write(obj.voteAverage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TvWatchlistModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TvFavoritelistModelAdapter extends TypeAdapter<TvFavoritelistModel> {
  @override
  final int typeId = 3;

  @override
  TvFavoritelistModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TvFavoritelistModel(
      posterPath: fields[0] as String,
      date: fields[1] as String,
      originalTitle: fields[2] as String,
      overView: fields[3] as String,
      originalLanguage: fields[4] as String,
      backdropPath: fields[5] as String,
      id: fields[6] as int,
      voteAverage: fields[7] as double?,
    );
  }

  @override
  void write(BinaryWriter writer, TvFavoritelistModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.posterPath)
      ..writeByte(1)
      ..write(obj.date)
      ..writeByte(2)
      ..write(obj.originalTitle)
      ..writeByte(3)
      ..write(obj.overView)
      ..writeByte(4)
      ..write(obj.originalLanguage)
      ..writeByte(5)
      ..write(obj.backdropPath)
      ..writeByte(6)
      ..write(obj.id)
      ..writeByte(7)
      ..write(obj.voteAverage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TvFavoritelistModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class UserNameModelAdapter extends TypeAdapter<UserNameModel> {
  @override
  final int typeId = 4;

  @override
  UserNameModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserNameModel(
      username: fields[0] as String,
    );
  }

  @override
  void write(BinaryWriter writer, UserNameModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.username);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserNameModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
