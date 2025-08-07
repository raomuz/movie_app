import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:http/http.dart' as http;
import 'package:in_app_review/in_app_review.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:movie_app1/controllers/adscontroller.dart';
import 'package:movie_app1/screens/bottom_navigation.dart';
import 'package:movie_app1/screens/details%20screen.dart';
import 'package:movie_app1/screens/moviesfavoritelist.dart';
import 'package:movie_app1/screens/movieswatchlist.dart';
import 'package:movie_app1/screens/tv_favoritelist.dart';
import 'package:movie_app1/screens/tv_watchlist.dart';
import 'package:movie_app1/utils/utilities.dart';

import 'Models/hive_database_model.dart';
import 'Models/upcomingmodel.dart';
import 'box/movies_favoritelist_boxes.dart';
import 'box/movies_watchlist_boxes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _topscrollController = ScrollController();
  final _relscrollController = ScrollController();
  final _nowscrollController = ScrollController();
  final _popscrollController = ScrollController();

  final AdsController controller = Get.put(AdsController());

  bool isloading = false;
  bool isswiched = false;
  int _page = 1;

  final List<Results> trending = [];
  final List<Results> popular = [];
  final List<Results> toprated = [];
  final List<Results> releases = [];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    return MaterialApp(
        theme: ThemeData.dark(),
        debugShowCheckedModeBanner: false,
        home: DefaultTabController(
          length: 4,
          child: Scaffold(
              appBar: AppBar(
                  title: const Text(
                    'Movies',
                    style: TextStyle(
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w900,
                        fontSize: 27),
                  ),
                  bottom: const TabBar(
                      unselectedLabelColor: Colors.white,
                      indicatorColor: Colors.white,
                      indicatorWeight: 5,
                      dividerColor: Colors.white,
                      tabs: [
                        Tab(
                          child: Text(
                            'Trending',
                            maxLines: 1,
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                        Tab(
                          child: Text(
                            'Popular',
                            maxLines: 1,
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                        Tab(
                          child: Text(
                            'Top Rated',
                            maxLines: 1,
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                        Tab(
                          child: Text(
                            'Releases',
                            maxLines: 1,
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                      ])),
              drawer: Drawer(
                width: 270,
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    DrawerHeader(
                      decoration: BoxDecoration(
                        color: Colors.white10,
                      ),
                      child: Center(
                          child: Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 70,
                              width: 70,
                              child: CircleAvatar(
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(40),
                                    child: Image.asset('images/2avii.png')),
                              ),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 3),
                                  child: Text(
                                    "Welcome to",
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FontStyle.italic),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Padding(
                                  padding: const EdgeInsets.only(top: 3),
                                  child: Icon(
                                    Icons.waving_hand,
                                    color: Colors.amber,
                                  ),
                                )
                              ],
                            ),
                            Text(
                              'Stream Movies',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500),
                            )
                          ],
                        ),
                      )),
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.home,
                      ),
                      title: Text('Home'),
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => BottomNavigation()));
                      },
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.video_collection,
                      ),
                      title: Text('WatchList Movies'),
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => MoviesWatchlist()));
                      },
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.favorite,
                      ),
                      title: Text('Favorite Movies'),
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => MoviesFavoritelist()));
                      },
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.video_collection,
                      ),
                      title: Text('Watclist TV'),
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => TvWatchlist()));
                      },
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.favorite,
                      ),
                      title: Text('Favorite TV'),
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => TvFavoritelist()));
                      },
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.star,
                      ),
                      title: Text('Feedback'),
                      onTap: () async {
                        final InAppReview inAppReview = InAppReview.instance;

                        inAppReview.openStoreListing(
                            appStoreId: 'com.movie.movie_app1',
                            microsoftStoreId: '...');
                      },
                    ),
                  ],
                ),
              ),
              body: TabBarView(
                children: [
                  FutureBuilder(
                      future: gettrending(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return Center(
                              child: LoadingAnimationWidget.flickr(
                                  leftDotColor: Colors.yellowAccent,
                                  rightDotColor: Colors.red,
                                  size: 25));
                        } else {
                          return ListView.builder(
                              controller: _nowscrollController,
                              scrollDirection: Axis.vertical,
                              itemCount: snapshot.data!.length,
                              itemBuilder: (context, index) {
                                final tre = trending[index];
                                _nowscrollController.addListener(() {
                                  if (_nowscrollController.position.pixels ==
                                      _nowscrollController
                                          .position.maxScrollExtent) {
                                    setState(() {});
                                  }
                                });
                                return Column(
                                  children: [
                                    if (index % 20 == 0 && index > 0)
                                      Container(
                                        height: 40,
                                        child: AdWidget(
                                          ad: BannerAd(
                                              size: AdSize.banner,
                                              adUnitId: adUnitId,
                                              listener: BannerAdListener(
                                                  onAdLoaded: (ad) {
                                                _bannerAd = ad as BannerAd?;
                                                setState(() {
                                                  AdLoaded = true;
                                                });
                                              }, onAdFailedToLoad: (ad, error) {
                                                ad.dispose();
                                              }),
                                              request: AdRequest())
                                            ..load(),
                                        ),
                                      ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          10, 10, 10, 1),
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) => Details(
                                                      id: trending[index]
                                                          .id
                                                          .toString(),
                                                      poster: trending[index]
                                                          .posterPath
                                                          .toString(),
                                                      date: trending[index]
                                                          .releaseDate
                                                          .toString(),
                                                      title: trending[index]
                                                          .originalTitle
                                                          .toString(),
                                                      overview: trending[index]
                                                          .overview
                                                          .toString(),
                                                      language: trending[index]
                                                          .originalLanguage
                                                          .toString(),
                                                      backdrop: trending[index]
                                                          .backdropPath
                                                          .toString())));
                                        },
                                        child: Material(
                                          elevation: 3,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          child: SizedBox(
                                            height: 110,
                                            child: Stack(
                                              children: [
                                                SizedBox(
                                                  height: 110,
                                                  width: 90,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    child: CachedNetworkImage(
                                                      imageUrl:
                                                          'https://image.tmdb.org/t/p/original/${tre.posterPath}',
                                                      placeholder: (context,
                                                              url) =>
                                                          Center(
                                                              child: LoadingAnimationWidget.flickr(
                                                                  leftDotColor:
                                                                      Colors
                                                                          .yellowAccent,
                                                                  rightDotColor:
                                                                      Colors
                                                                          .red,
                                                                  size: 15)),
                                                      fit: BoxFit.fill,
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          const Center(
                                                        child: Icon(
                                                          Icons.broken_image,
                                                          color: Colors.black26,
                                                          size: 90,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 110,
                                                          top: 5,
                                                          right: 80),
                                                  child: Text(
                                                    trending[index]
                                                        .originalTitle
                                                        .toString(),
                                                    style: const TextStyle(
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FontStyle.italic),
                                                    maxLines: 2,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 110,
                                                          top: 92,
                                                          bottom: 5),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.calendar_month,
                                                        size: 15,
                                                        color: Colors
                                                            .purple.shade300,
                                                      ),
                                                      Text(
                                                        trending[index]
                                                            .releaseDate
                                                            .toString(),
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w900),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  height: 25,
                                                  width: 60,
                                                  margin: const EdgeInsets.only(
                                                      left: 110, top: 65),
                                                  child: Stack(
                                                    children: [
                                                      const Icon(
                                                        Icons.star,
                                                        color: Colors.yellow,
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 27,
                                                                top: 2),
                                                        child: Text(
                                                          trending[index]
                                                              .voteAverage
                                                              .toString(),
                                                          style: const TextStyle(
                                                              fontSize: 15,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w900),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                if (index ==
                                                        trending.length - 1 &&
                                                    isloading)
                                                  Align(
                                                    alignment:
                                                        Alignment.bottomCenter,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 20),
                                                      child: Container(
                                                          height: 30,
                                                          child: Align(
                                                              alignment: Alignment
                                                                  .bottomCenter,
                                                              child:
                                                                  const SpinKitThreeBounce(
                                                                color: Colors
                                                                    .yellowAccent,
                                                                size: 25,
                                                              ))),
                                                    ),
                                                  ),
                                                SizedBox(
                                                  height: 32,
                                                  width: 32,
                                                  child: CircleAvatar(
                                                    backgroundColor:
                                                        Colors.black54,
                                                    child: PopupMenuButton<
                                                            String>(
                                                        onSelected:
                                                            (String value) {
                                                          setState(() {});
                                                        },
                                                        itemBuilder:
                                                            (BuildContext
                                                                    context) =>
                                                                <PopupMenuEntry<
                                                                    String>>[
                                                                  PopupMenuItem<
                                                                      String>(
                                                                    onTap: () {
                                                                      Utilities()
                                                                          .ToastMessage();
                                                                      final data = MoviesWatchlistModel(
                                                                          id: trending[index]
                                                                              .id!
                                                                              .toInt(),
                                                                          originalTitle: trending[index]
                                                                              .originalTitle
                                                                              .toString(),
                                                                          overView: trending[index]
                                                                              .overview
                                                                              .toString(),
                                                                          date: trending[index]
                                                                              .releaseDate
                                                                              .toString(),
                                                                          originalLanguage: trending[index]
                                                                              .originalLanguage
                                                                              .toString(),
                                                                          backdropPath: trending[index]
                                                                              .backdropPath
                                                                              .toString(),
                                                                          posterPath: trending[index]
                                                                              .posterPath
                                                                              .toString(),
                                                                          voteAverage:
                                                                              trending[index].voteAverage);
                                                                      final box =
                                                                          MoviesWatchlistBoxes
                                                                              .getwachlistmovies();
                                                                      box.add(
                                                                          data);
                                                                      data.save();
                                                                    },
                                                                    value:
                                                                        'Option 1',
                                                                    child: Row(
                                                                      children: [
                                                                        Icon(Icons
                                                                            .video_collection),
                                                                        Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              8.0),
                                                                          child:
                                                                              Text('Add to Watchlist'),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  PopupMenuItem<
                                                                      String>(
                                                                    onTap: () {
                                                                      Utilities()
                                                                          .ToastMessage();
                                                                      final data = MoviesFavoritelistModel(
                                                                          id: trending[index]
                                                                              .id!
                                                                              .toInt(),
                                                                          originalTitle: trending[index]
                                                                              .originalTitle
                                                                              .toString(),
                                                                          overView: trending[index]
                                                                              .overview
                                                                              .toString(),
                                                                          datem: trending[index]
                                                                              .releaseDate
                                                                              .toString(),
                                                                          orignalLanguage: trending[index]
                                                                              .originalLanguage
                                                                              .toString(),
                                                                          backdropPath: trending[index]
                                                                              .backdropPath
                                                                              .toString(),
                                                                          posterPath: trending[index]
                                                                              .posterPath
                                                                              .toString(),
                                                                          votem:
                                                                              trending[index].voteAverage);
                                                                      final box =
                                                                          MoviesFavoriteBoxes
                                                                              .getfavoritemovies();
                                                                      box.add(
                                                                          data);
                                                                      data.save();
                                                                    },
                                                                    value:
                                                                        'Option 2',
                                                                    child: Row(
                                                                      children: [
                                                                        Icon(Icons
                                                                            .favorite),
                                                                        Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              8.0),
                                                                          child:
                                                                              Text('Add to Favorite'),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                        child: Align(
                                                          alignment:
                                                              Alignment.topLeft,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child: Center(
                                                              child: Icon(
                                                                size: 18,
                                                                Icons
                                                                    .keyboard_control_outlined,
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                            ),
                                                          ),
                                                        )),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                );
                              });
                        }
                      }),
                  FutureBuilder(
                      future: getpopular(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return Center(
                              child: LoadingAnimationWidget.flickr(
                                  leftDotColor: Colors.yellowAccent,
                                  rightDotColor: Colors.red,
                                  size: 25));
                        } else {
                          return ListView.builder(
                              controller: _popscrollController,
                              scrollDirection: Axis.vertical,
                              itemCount: popular.length,
                              itemBuilder: (context, index) {
                                final pop = popular[index];
                                _popscrollController.addListener(() {
                                  if (_popscrollController.position.pixels ==
                                      _popscrollController
                                          .position.maxScrollExtent) {
                                    setState(() {});
                                  }
                                });
                                return Column(
                                  children: [
                                    if (index % 20 == 0 && index > 0)
                                      Container(
                                        height: 40,
                                        child: AdWidget(
                                          ad: BannerAd(
                                              size: AdSize.banner,
                                              adUnitId: adUnitId,
                                              listener: BannerAdListener(
                                                  onAdLoaded: (ad) {
                                                _bannerAd = ad as BannerAd?;
                                                setState(() {
                                                  AdLoaded = true;
                                                });
                                              }, onAdFailedToLoad: (ad, error) {
                                                ad.dispose();
                                              }),
                                              request: AdRequest())
                                            ..load(),
                                        ),
                                      ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          10, 10, 10, 1),
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) => Details(
                                                      id: popular[index]
                                                          .id
                                                          .toString(),
                                                      poster: popular[index]
                                                          .posterPath
                                                          .toString(),
                                                      date: popular[index]
                                                          .releaseDate
                                                          .toString(),
                                                      title: popular[index]
                                                          .originalTitle
                                                          .toString(),
                                                      overview: popular[index]
                                                          .overview
                                                          .toString(),
                                                      language: popular[index]
                                                          .originalLanguage
                                                          .toString(),
                                                      backdrop: popular[index]
                                                          .backdropPath
                                                          .toString())));
                                        },
                                        child: Material(
                                          elevation: 3,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          child: SizedBox(
                                            height: 110,
                                            child: Stack(
                                              children: [
                                                SizedBox(
                                                  height: 110,
                                                  width: 90,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    child: CachedNetworkImage(
                                                      imageUrl:
                                                          'https://image.tmdb.org/t/p/original/${pop.posterPath}',
                                                      placeholder: (context,
                                                              url) =>
                                                          Center(
                                                              child: LoadingAnimationWidget.flickr(
                                                                  leftDotColor:
                                                                      Colors
                                                                          .yellowAccent,
                                                                  rightDotColor:
                                                                      Colors
                                                                          .red,
                                                                  size: 15)),
                                                      fit: BoxFit.fill,
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          const Center(
                                                        child: Icon(
                                                          Icons.broken_image,
                                                          color: Colors.black26,
                                                          size: 90,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 110,
                                                          top: 5,
                                                          right: 80),
                                                  child: Text(
                                                    popular[index]
                                                        .originalTitle
                                                        .toString(),
                                                    style: const TextStyle(
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FontStyle.italic),
                                                    maxLines: 2,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 110,
                                                          top: 92,
                                                          bottom: 5),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.calendar_month,
                                                        size: 15,
                                                        color: Colors
                                                            .purple.shade300,
                                                      ),
                                                      Text(
                                                        popular[index]
                                                            .releaseDate
                                                            .toString(),
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w900),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  height: 25,
                                                  width: 60,
                                                  margin: const EdgeInsets.only(
                                                      left: 110, top: 65),
                                                  child: Stack(
                                                    children: [
                                                      const Icon(
                                                        Icons.star,
                                                        color: Colors.yellow,
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 27,
                                                                top: 2),
                                                        child: Text(
                                                          popular[index]
                                                              .voteAverage
                                                              .toString(),
                                                          style: const TextStyle(
                                                              fontSize: 15,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w900),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                if (index ==
                                                        popular.length - 1 &&
                                                    isloading)
                                                  Align(
                                                    alignment:
                                                        Alignment.bottomCenter,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 20),
                                                      child: Container(
                                                          height: 30,
                                                          child: Align(
                                                              alignment: Alignment
                                                                  .bottomCenter,
                                                              child:
                                                                  const SpinKitThreeBounce(
                                                                color: Colors
                                                                    .yellowAccent,
                                                                size: 25,
                                                              ))),
                                                    ),
                                                  ),
                                                SizedBox(
                                                  height: 32,
                                                  width: 32,
                                                  child: CircleAvatar(
                                                    backgroundColor:
                                                        Colors.black54,
                                                    child: PopupMenuButton<
                                                            String>(
                                                        onSelected:
                                                            (String value) {
                                                          setState(() {});
                                                        },
                                                        itemBuilder:
                                                            (BuildContext
                                                                    context) =>
                                                                <PopupMenuEntry<
                                                                    String>>[
                                                                  PopupMenuItem<
                                                                      String>(
                                                                    onTap: () {
                                                                      Utilities()
                                                                          .ToastMessage();
                                                                      final data = MoviesWatchlistModel(
                                                                          id: popular[index]
                                                                              .id!
                                                                              .toInt(),
                                                                          originalTitle: popular[index]
                                                                              .originalTitle
                                                                              .toString(),
                                                                          overView: popular[index]
                                                                              .overview
                                                                              .toString(),
                                                                          date: popular[index]
                                                                              .releaseDate
                                                                              .toString(),
                                                                          originalLanguage: popular[index]
                                                                              .originalLanguage
                                                                              .toString(),
                                                                          backdropPath: popular[index]
                                                                              .backdropPath
                                                                              .toString(),
                                                                          posterPath: popular[index]
                                                                              .posterPath
                                                                              .toString(),
                                                                          voteAverage:
                                                                              popular[index].voteAverage);
                                                                      final box =
                                                                          MoviesWatchlistBoxes
                                                                              .getwachlistmovies();
                                                                      box.add(
                                                                          data);
                                                                      data.save();
                                                                    },
                                                                    value:
                                                                        'Option 1',
                                                                    child: Row(
                                                                      children: [
                                                                        Icon(Icons
                                                                            .video_collection),
                                                                        Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              8.0),
                                                                          child:
                                                                              Text('Add to Watchlist'),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  PopupMenuItem<
                                                                      String>(
                                                                    onTap: () {
                                                                      Utilities()
                                                                          .ToastMessage();
                                                                      final data = MoviesFavoritelistModel(
                                                                          id: popular[index]
                                                                              .id!
                                                                              .toInt(),
                                                                          originalTitle: popular[index]
                                                                              .originalTitle
                                                                              .toString(),
                                                                          overView: popular[index]
                                                                              .overview
                                                                              .toString(),
                                                                          datem: popular[index]
                                                                              .releaseDate
                                                                              .toString(),
                                                                          orignalLanguage: popular[index]
                                                                              .originalLanguage
                                                                              .toString(),
                                                                          backdropPath: popular[index]
                                                                              .backdropPath
                                                                              .toString(),
                                                                          posterPath: popular[index]
                                                                              .posterPath
                                                                              .toString(),
                                                                          votem:
                                                                              popular[index].voteAverage);
                                                                      final box =
                                                                          MoviesFavoriteBoxes
                                                                              .getfavoritemovies();
                                                                      box.add(
                                                                          data);
                                                                      data.save();
                                                                    },
                                                                    value:
                                                                        'Option 2',
                                                                    child: Row(
                                                                      children: [
                                                                        Icon(Icons
                                                                            .favorite),
                                                                        Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              8.0),
                                                                          child:
                                                                              Text('Add to Favorite'),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                        child: Align(
                                                          alignment:
                                                              Alignment.topLeft,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child: Center(
                                                              child: Icon(
                                                                size: 18,
                                                                Icons
                                                                    .keyboard_control_outlined,
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                            ),
                                                          ),
                                                        )),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                );
                              });
                        }
                      }),
                  FutureBuilder(
                      future: gettoprated(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return Center(
                              child: LoadingAnimationWidget.flickr(
                                  leftDotColor: Colors.yellowAccent,
                                  rightDotColor: Colors.red,
                                  size: 25));
                        } else {
                          return ListView.builder(
                              controller: _topscrollController,
                              scrollDirection: Axis.vertical,
                              itemCount: toprated.length,
                              itemBuilder: (context, index) {
                                final top = toprated[index];
                                _topscrollController.addListener(() {
                                  if (_topscrollController.position.pixels ==
                                      _topscrollController
                                          .position.maxScrollExtent) {
                                    setState(() {});
                                  }
                                });
                                return Column(
                                  children: [
                                    if (index % 20 == 0 && index > 0)
                                      Container(
                                        height: 40,
                                        child: AdWidget(
                                          ad: BannerAd(
                                              size: AdSize.banner,
                                              adUnitId: adUnitId,
                                              listener: BannerAdListener(
                                                  onAdLoaded: (ad) {
                                                _bannerAd = ad as BannerAd?;
                                                setState(() {
                                                  AdLoaded = true;
                                                });
                                              }, onAdFailedToLoad: (ad, error) {
                                                ad.dispose();
                                              }),
                                              request: AdRequest())
                                            ..load(),
                                        ),
                                      ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          10, 10, 10, 1),
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) => Details(
                                                      id: toprated[index]
                                                          .id
                                                          .toString(),
                                                      poster: toprated[index]
                                                          .posterPath
                                                          .toString(),
                                                      date: toprated[index]
                                                          .releaseDate
                                                          .toString(),
                                                      title: toprated[index]
                                                          .originalTitle
                                                          .toString(),
                                                      overview: toprated[index]
                                                          .overview
                                                          .toString(),
                                                      language: toprated[index]
                                                          .originalLanguage
                                                          .toString(),
                                                      backdrop: toprated[index]
                                                          .backdropPath
                                                          .toString())));
                                        },
                                        child: Material(
                                          elevation: 3,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          child: SizedBox(
                                            height: 110,
                                            child: Stack(
                                              children: [
                                                SizedBox(
                                                  height: 110,
                                                  width: 90,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    child: CachedNetworkImage(
                                                      imageUrl:
                                                          'https://image.tmdb.org/t/p/original/${top.posterPath}',
                                                      placeholder: (context,
                                                              url) =>
                                                          Center(
                                                              child: LoadingAnimationWidget.flickr(
                                                                  leftDotColor:
                                                                      Colors
                                                                          .yellowAccent,
                                                                  rightDotColor:
                                                                      Colors
                                                                          .red,
                                                                  size: 15)),
                                                      fit: BoxFit.fill,
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          const Center(
                                                        child: Icon(
                                                          Icons.broken_image,
                                                          color: Colors.black26,
                                                          size: 90,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 110,
                                                          top: 5,
                                                          right: 80),
                                                  child: Text(
                                                    toprated[index]
                                                        .originalTitle
                                                        .toString(),
                                                    style: const TextStyle(
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FontStyle.italic),
                                                    maxLines: 2,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 110,
                                                          top: 92,
                                                          bottom: 5),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.calendar_month,
                                                        size: 15,
                                                        color: Colors
                                                            .purple.shade300,
                                                      ),
                                                      Text(
                                                        toprated[index]
                                                            .releaseDate
                                                            .toString(),
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w900),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  height: 25,
                                                  width: 60,
                                                  margin: const EdgeInsets.only(
                                                      left: 110, top: 65),
                                                  child: Stack(
                                                    children: [
                                                      const Icon(
                                                        Icons.star,
                                                        color: Colors.yellow,
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 27,
                                                                top: 2),
                                                        child: Text(
                                                          toprated[index]
                                                              .voteAverage
                                                              .toString(),
                                                          style: const TextStyle(
                                                              fontSize: 15,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w900),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                if (index ==
                                                        toprated.length - 1 &&
                                                    isloading)
                                                  Align(
                                                    alignment:
                                                        Alignment.bottomCenter,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 20),
                                                      child: Container(
                                                          height: 30,
                                                          child: Align(
                                                              alignment: Alignment
                                                                  .bottomCenter,
                                                              child:
                                                                  const SpinKitThreeBounce(
                                                                color: Colors
                                                                    .yellowAccent,
                                                                size: 25,
                                                              ))),
                                                    ),
                                                  ),
                                                SizedBox(
                                                  height: 32,
                                                  width: 32,
                                                  child: CircleAvatar(
                                                    backgroundColor:
                                                        Colors.black54,
                                                    child: PopupMenuButton<
                                                            String>(
                                                        onSelected:
                                                            (String value) {
                                                          setState(() {});
                                                        },
                                                        itemBuilder:
                                                            (BuildContext
                                                                    context) =>
                                                                <PopupMenuEntry<
                                                                    String>>[
                                                                  PopupMenuItem<
                                                                      String>(
                                                                    onTap: () {
                                                                      Utilities()
                                                                          .ToastMessage();
                                                                      final data = MoviesWatchlistModel(
                                                                          id: toprated[index]
                                                                              .id!
                                                                              .toInt(),
                                                                          originalTitle: toprated[index]
                                                                              .originalTitle
                                                                              .toString(),
                                                                          overView: toprated[index]
                                                                              .overview
                                                                              .toString(),
                                                                          date: toprated[index]
                                                                              .releaseDate
                                                                              .toString(),
                                                                          originalLanguage: toprated[index]
                                                                              .originalLanguage
                                                                              .toString(),
                                                                          backdropPath: toprated[index]
                                                                              .backdropPath
                                                                              .toString(),
                                                                          posterPath: toprated[index]
                                                                              .posterPath
                                                                              .toString(),
                                                                          voteAverage:
                                                                              toprated[index].voteAverage);
                                                                      final box =
                                                                          MoviesWatchlistBoxes
                                                                              .getwachlistmovies();
                                                                      box.add(
                                                                          data);
                                                                      data.save();
                                                                    },
                                                                    value:
                                                                        'Option 1',
                                                                    child: Row(
                                                                      children: [
                                                                        Icon(Icons
                                                                            .video_collection),
                                                                        Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              8.0),
                                                                          child:
                                                                              Text('Add to Watchlist'),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  PopupMenuItem<
                                                                      String>(
                                                                    onTap: () {
                                                                      Utilities()
                                                                          .ToastMessage();
                                                                      final data = MoviesFavoritelistModel(
                                                                          id: toprated[index]
                                                                              .id!
                                                                              .toInt(),
                                                                          originalTitle: toprated[index]
                                                                              .originalTitle
                                                                              .toString(),
                                                                          overView: toprated[index]
                                                                              .overview
                                                                              .toString(),
                                                                          datem: toprated[index]
                                                                              .releaseDate
                                                                              .toString(),
                                                                          orignalLanguage: toprated[index]
                                                                              .originalLanguage
                                                                              .toString(),
                                                                          backdropPath: toprated[index]
                                                                              .backdropPath
                                                                              .toString(),
                                                                          posterPath: toprated[index]
                                                                              .posterPath
                                                                              .toString(),
                                                                          votem:
                                                                              toprated[index].voteAverage);
                                                                      final box =
                                                                          MoviesFavoriteBoxes
                                                                              .getfavoritemovies();
                                                                      box.add(
                                                                          data);
                                                                      data.save();
                                                                    },
                                                                    value:
                                                                        'Option 2',
                                                                    child: Row(
                                                                      children: [
                                                                        Icon(Icons
                                                                            .favorite),
                                                                        Padding(
                                                                          padding: const EdgeInsets
                                                                              .all(
                                                                              8.0),
                                                                          child:
                                                                              Text('Add to Favorite'),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                        child: Align(
                                                          alignment:
                                                              Alignment.topLeft,
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child: Center(
                                                              child: Icon(
                                                                size: 18,
                                                                Icons
                                                                    .keyboard_control_outlined,
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                            ),
                                                          ),
                                                        )),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              });
                        }
                      }),
                  FutureBuilder(
                      future: getreleases(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return Center(
                              child: LoadingAnimationWidget.flickr(
                                  leftDotColor: Colors.yellowAccent,
                                  rightDotColor: Colors.red,
                                  size: 25));
                        } else {
                          return ListView.builder(
                              controller: _relscrollController,
                              scrollDirection: Axis.vertical,
                              itemCount: releases.length,
                              itemBuilder: (context, index) {
                                final rel = releases[index];
                                _relscrollController.addListener(() {
                                  if (_relscrollController.position.pixels ==
                                      _relscrollController
                                          .position.maxScrollExtent) {
                                    setState(() {});
                                  }
                                });
                                return Column(
                                  children: [
                                    if (index % 20 == 0 && index > 0)
                                      Container(
                                        height: 40,
                                        child: AdWidget(
                                          ad: BannerAd(
                                              size: AdSize.banner,
                                              adUnitId: adUnitId,
                                              listener: BannerAdListener(
                                                  onAdLoaded: (ad) {
                                                _bannerAd = ad as BannerAd?;
                                                setState(() {
                                                  AdLoaded = true;
                                                });
                                              }, onAdFailedToLoad: (ad, error) {
                                                ad.dispose();
                                              }),
                                              request: AdRequest())
                                            ..load(),
                                        ),
                                      ),
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          10, 10, 10, 1),
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) => Details(
                                                      id: releases[index]
                                                          .id
                                                          .toString(),
                                                      poster: releases[index]
                                                          .posterPath
                                                          .toString(),
                                                      date: releases[index]
                                                          .releaseDate
                                                          .toString(),
                                                      title: releases[index]
                                                          .originalTitle
                                                          .toString(),
                                                      overview: releases[index]
                                                          .overview
                                                          .toString(),
                                                      language: releases[index]
                                                          .originalLanguage
                                                          .toString(),
                                                      backdrop: releases[index]
                                                          .backdropPath
                                                          .toString())));
                                        },
                                        child: Material(
                                          elevation: 3,
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          child: SizedBox(
                                            height: 110,
                                            child: Stack(
                                              children: [
                                                SizedBox(
                                                  height: 110,
                                                  width: 90,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    child: CachedNetworkImage(
                                                      imageUrl:
                                                          'https://image.tmdb.org/t/p/original/${rel.posterPath}',
                                                      placeholder: (context,
                                                              url) =>
                                                          Center(
                                                              child: LoadingAnimationWidget.flickr(
                                                                  leftDotColor:
                                                                      Colors
                                                                          .yellowAccent,
                                                                  rightDotColor:
                                                                      Colors
                                                                          .red,
                                                                  size: 15)),
                                                      fit: BoxFit.fill,
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          const Center(
                                                        child: Icon(
                                                          Icons.broken_image,
                                                          color: Colors.black26,
                                                          size: 90,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 110,
                                                          top: 5,
                                                          right: 80),
                                                  child: Text(
                                                    releases[index]
                                                        .originalTitle
                                                        .toString(),
                                                    style: const TextStyle(
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontStyle:
                                                            FontStyle.italic),
                                                    maxLines: 2,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 110,
                                                          top: 92,
                                                          bottom: 5),
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.calendar_month,
                                                        size: 15,
                                                        color: Colors
                                                            .purple.shade300,
                                                      ),
                                                      Text(
                                                        releases[index]
                                                            .releaseDate
                                                            .toString(),
                                                        style: const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w900),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(
                                                  height: 25,
                                                  width: 60,
                                                  margin: const EdgeInsets.only(
                                                      left: 110, top: 65),
                                                  child: Stack(
                                                    children: [
                                                      const Icon(
                                                        Icons.star,
                                                        color: Colors.yellow,
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 27,
                                                                top: 2),
                                                        child: Text(
                                                          releases[index]
                                                              .voteAverage
                                                              .toString(),
                                                          style: const TextStyle(
                                                              fontSize: 15,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w900),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                if (index ==
                                                        releases.length - 1 &&
                                                    isloading)
                                                  Align(
                                                    alignment:
                                                        Alignment.bottomCenter,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 20),
                                                      child: Container(
                                                          height: 30,
                                                          child: Align(
                                                              alignment: Alignment
                                                                  .bottomCenter,
                                                              child:
                                                                  const SpinKitThreeBounce(
                                                                color: Colors
                                                                    .yellowAccent,
                                                                size: 25,
                                                              ))),
                                                    ),
                                                  ),
                                                SizedBox(
                                                  height: 32,
                                                  width: 32,
                                                  child: CircleAvatar(
                                                    backgroundColor:
                                                        Colors.black54,
                                                    child:
                                                        PopupMenuButton<String>(
                                                      onSelected:
                                                          (String value) {
                                                        setState(() {});
                                                      },
                                                      itemBuilder: (BuildContext
                                                              context) =>
                                                          <PopupMenuEntry<
                                                              String>>[
                                                        PopupMenuItem<String>(
                                                          onTap: () {
                                                            Utilities()
                                                                .ToastMessage();
                                                            final data = MoviesWatchlistModel(
                                                                id: releases[index]
                                                                    .id!
                                                                    .toInt(),
                                                                originalTitle:
                                                                    releases[index]
                                                                        .originalTitle
                                                                        .toString(),
                                                                overView: releases[
                                                                        index]
                                                                    .overview
                                                                    .toString(),
                                                                date: releases[
                                                                        index]
                                                                    .releaseDate
                                                                    .toString(),
                                                                originalLanguage:
                                                                    releases[index]
                                                                        .originalLanguage
                                                                        .toString(),
                                                                backdropPath:
                                                                    releases[index]
                                                                        .backdropPath
                                                                        .toString(),
                                                                posterPath: releases[
                                                                        index]
                                                                    .posterPath
                                                                    .toString(),
                                                                voteAverage:
                                                                    releases[index]
                                                                        .voteAverage);
                                                            final box =
                                                                MoviesWatchlistBoxes
                                                                    .getwachlistmovies();
                                                            box.add(data);
                                                            data.save();
                                                          },
                                                          value: 'Option 1',
                                                          child: Row(
                                                            children: [
                                                              Icon(Icons
                                                                  .video_collection),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(
                                                                        8.0),
                                                                child: Text(
                                                                    'Add to Watchlist'),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        PopupMenuItem<String>(
                                                          onTap: () {
                                                            Utilities()
                                                                .ToastMessage();
                                                            final data = MoviesFavoritelistModel(
                                                                id: releases[index]
                                                                    .id!
                                                                    .toInt(),
                                                                originalTitle:
                                                                    releases[index]
                                                                        .originalTitle
                                                                        .toString(),
                                                                overView: releases[
                                                                        index]
                                                                    .overview
                                                                    .toString(),
                                                                datem: releases[
                                                                        index]
                                                                    .releaseDate
                                                                    .toString(),
                                                                orignalLanguage:
                                                                    releases[index]
                                                                        .originalLanguage
                                                                        .toString(),
                                                                backdropPath:
                                                                    releases[index]
                                                                        .backdropPath
                                                                        .toString(),
                                                                posterPath:
                                                                    releases[index]
                                                                        .posterPath
                                                                        .toString(),
                                                                votem: releases[
                                                                        index]
                                                                    .voteAverage);
                                                            final box =
                                                                MoviesFavoriteBoxes
                                                                    .getfavoritemovies();
                                                            box.add(data);
                                                            data.save();
                                                          },
                                                          value: 'Option 2',
                                                          child: Row(
                                                            children: [
                                                              Icon(Icons
                                                                  .favorite),
                                                              Padding(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(
                                                                        8.0),
                                                                child: Text(
                                                                    'Add to Favorite'),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                      child: Align(
                                                        alignment:
                                                            Alignment.topLeft,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(8.0),
                                                          child: Center(
                                                            child: Icon(
                                                              size: 18,
                                                              Icons
                                                                  .keyboard_control_outlined,
                                                              color: Colors.red,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              });
                        }
                      }),
                ],
              )),
        ));
  }

  ///for showing banner ads
  BannerAd? _bannerAd;
  bool AdLoaded = false;

  final adUnitId = 'ca-app-pub-5494343373330413/4193581557';

  /// get trending movies from api

  Future<List<Results>> gettrending() async {
    isloading = true;

    setState(() {
      _page++;
    });
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/movie/upcoming?api_key=68f61d3009b34b74785c35926627fa00&page=$_page'),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['results']) {
        trending.add(Results.fromJson(i));
      }
      return trending;
    } else {
      return trending;
    }
  }

  /// get popular movies from api
  Future<List<Results>> getpopular() async {
    isloading = true;

    setState(() {
      _page++;
    });
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/movie/popular?api_key=68f61d3009b34b74785c35926627fa00&page=$_page'),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['results']) {
        popular.add(Results.fromJson(i));
      }
      return popular;
    } else {
      return popular;
    }
  }

  /// get toprated movies from api

  Future<List<Results>> gettoprated() async {
    isloading = true;

    setState(() {
      _page++;
    });
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/movie/top_rated?api_key=68f61d3009b34b74785c35926627fa00&page=$_page'),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['results']) {
        toprated.add(Results.fromJson(i));
      }
      return toprated;
    } else {
      return toprated;
    }
  }

  ///get releases movies from api

  Future<List<Results>> getreleases() async {
    isloading = true;

    setState(() {
      _page++;
    });
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/movie/now_playing?api_key=68f61d3009b34b74785c35926627fa00&page=$_page'),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['results']) {
        releases.add(Results.fromJson(i));
      }
      return releases;
    } else {
      return releases;
    }
  }
}
