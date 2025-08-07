import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:http/http.dart' as http;
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:movie_app1/screens/bottom_navigation.dart';
import 'package:movie_app1/screens/searchresult.dart';

import '../Models/hive_database_model.dart';
import '../Models/upcomingmodel.dart';
import '../box/movies_favoritelist_boxes.dart';
import '../box/movies_watchlist_boxes.dart';
import '../utils/utilities.dart';
import 'details screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  bool isloading = false;
  String query = '';
  final _scrollController = ScrollController();
  List<Results> trending = [];
  int _page = 1;

  Future<List<Results>> gettrending() async {
    isloading = true;
    setState(() {
      _page++;
    });
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/trending/all/day?api_key=68f61d3009b34b74785c35926627fa00&page=$_page'),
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

  final SearchController _searchController = SearchController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: Scaffold(
          appBar: AppBar(
            title: Text(
              'Search Movies',
              style: TextStyle(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w900,
                  fontSize: 27),
            ),
            leading: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(50)),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => BottomNavigation()));
                  },
                  child: Icon(
                    Icons.arrow_back_ios_rounded,
                  ),
                ),
              ),
            ),
          ),
          body: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 30, left: 25, right: 25),
                child: SearchBar(
                    onSubmitted: (text) {
                      setState(() {
                        query = text;
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    SearchResult(myquery: query)));
                      });
                    },
                    hintText: 'Search...',
                    keyboardType: TextInputType.text,
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    onChanged: (text) {
                      setState(() {
                        query = text;
                      });
                    },
                    trailing: [
                      InkWell(
                          onTap: () {
                            _searchController.clear();
                          },
                          child: const Padding(
                            padding: EdgeInsets.only(right: 10),
                            child: Icon(
                              Icons.clear,
                            ),
                          )),
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SearchResult(
                                            myquery: query,
                                          )));
                            },
                            child: const Icon(
                              Icons.search,
                            )),
                      ),
                    ]),
              ),
              const Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: EdgeInsets.only(top: 90, left: 10),
                    child: Text(
                      'Trending This day',
                      style: TextStyle(
                          fontSize: 22,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w900),
                    ),
                  )),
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
                      return Padding(
                        padding: const EdgeInsets.only(top: 120),
                        child: ListView.builder(
                            controller: _scrollController,
                            scrollDirection: Axis.vertical,
                            itemCount: trending.length,
                            itemBuilder: (context, index) {
                              final pop = trending[index];
                              _scrollController.addListener(() {
                                if (_scrollController.position.pixels ==
                                    _scrollController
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
                                        borderRadius: BorderRadius.circular(15),
                                        elevation: 3,
                                        child: SizedBox(
                                          height: 110,
                                          child: Stack(
                                            children: [
                                              SizedBox(
                                                height: 110,
                                                width: 90,
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                  child: CachedNetworkImage(
                                                    imageUrl:
                                                        'https://image.tmdb.org/t/p/original/${pop.posterPath}',
                                                    placeholder: (context, url) => Center(
                                                        child: LoadingAnimationWidget
                                                            .flickr(
                                                                leftDotColor: Colors
                                                                    .yellowAccent,
                                                                rightDotColor:
                                                                    Colors.red,
                                                                size: 15)),
                                                    fit: BoxFit.fill,
                                                    errorWidget:
                                                        (context, url, error) =>
                                                            Icon(
                                                      Icons.broken_image,
                                                      color: Colors.black26,
                                                      size: 90,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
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
                                                padding: const EdgeInsets.only(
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
                                                              FontWeight.w900),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Container(
                                                margin: const EdgeInsets.only(
                                                    left: 110, top: 65),
                                                height: 25,
                                                width: 60,
                                                child: Stack(
                                                  children: [
                                                    const Icon(
                                                      Icons.star,
                                                      color: Colors.yellow,
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 27, top: 2),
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
                                                const Align(
                                                  alignment:
                                                      Alignment.bottomCenter,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        top: 20),
                                                    child: SizedBox(
                                                        height: 30,
                                                        child: Align(
                                                            alignment: Alignment
                                                                .bottomCenter,
                                                            child:
                                                                SpinKitThreeBounce(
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
                                                                        child: Text(
                                                                            'Add to Watchlist'),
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
                                                                        votem: trending[index]
                                                                            .voteAverage);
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
                            }),
                      );
                    }
                  }),
            ],
          )),
    );
  }

  ///for showing banner ads
  BannerAd? _bannerAd;
  bool AdLoaded = false;

  final adUnitId = 'ca-app-pub-5494343373330413/4193581557';
}
