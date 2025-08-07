import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive/hive.dart';
import 'package:movie_app1/screens/splash_screen.dart';
import 'package:path_provider/path_provider.dart';

import 'Models/hive_database_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();

  var MoviesWatchlistdirectory = await getApplicationDocumentsDirectory();
  Hive.init(MoviesWatchlistdirectory.path);
  Hive.registerAdapter(MoviesWatchlistModelAdapter());
  await Hive.openBox<MoviesWatchlistModel>('MoviesWatchlist');

  var Moviesfavoritedirectory = await getApplicationDocumentsDirectory();
  Hive.init(Moviesfavoritedirectory.path);
  Hive.registerAdapter(MoviesFavoritelistModelAdapter());
  await Hive.openBox<MoviesFavoritelistModel>('MoviesFavorite');

  var Tvwatchlistdirectory = await getApplicationDocumentsDirectory();
  Hive.init(Tvwatchlistdirectory.path);
  Hive.registerAdapter(TvWatchlistModelAdapter());
  await Hive.openBox<TvWatchlistModel>('TvWatchlist');

  var Tvfavoritedirectory = await getApplicationDocumentsDirectory();
  Hive.init(Tvfavoritedirectory.path);
  Hive.registerAdapter(TvFavoritelistModelAdapter());
  await Hive.openBox<TvFavoritelistModel>('TvFavoritelist');

  var userdirectory = await getApplicationDocumentsDirectory();
  Hive.init(userdirectory.path);
  Hive.registerAdapter(UserNameModelAdapter());
  await Hive.openBox<UserNameModel>('username');

  Platform.isAndroid
      ? await Firebase.initializeApp(
          options: FirebaseOptions(
              apiKey: "AIzaSyCxId4jC_DA8-LfJtGiPmtrersS258WOdA",
              appId: "1:873189636225:android:cfede8cd8ca12c6ee03580",
              messagingSenderId: "873189636225",
              projectId: "stream-movies-7f620"))
      : await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(),
        home: SplashScreen());
  }
}
