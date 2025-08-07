import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:http/http.dart' as http;
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../Models/hive_database_model.dart';
import '../Models/upcomingmodel.dart';
import '../box/movies_favoritelist_boxes.dart';
import '../box/movies_watchlist_boxes.dart';
import '../utils/utilities.dart';
import 'details screen.dart';

class SearchResult extends StatefulWidget {
  final String myquery;
  const SearchResult({required this.myquery, super.key});

  @override
  State<SearchResult> createState() => _SearchResultState();
}

class _SearchResultState extends State<SearchResult> {
  final _scrollController = ScrollController();
  List<Results> searchr = [];

  Future<List<Results>> getsearchresult() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/search/movie?api_key=68f61d3009b34b74785c35926627fa00&query=${widget.myquery}'),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['results']) {
        searchr.add(Results.fromJson(i));
      }
      return searchr;
    } else {
      return searchr;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          appBar: AppBar(
            title: Text(
              'Results',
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
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.arrow_back_ios_rounded,
                  ),
                ),
              ),
            ),
          ),
          body: FutureBuilder(
              future: getsearchresult(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(
                      child: LoadingAnimationWidget.flickr(
                          leftDotColor: Colors.yellowAccent,
                          rightDotColor: Colors.red,
                          size: 25));
                } else if (searchr.isEmpty) {
                  return Center(
                    child: Text(
                      'No data Found',
                      style: TextStyle(color: Colors.yellowAccent),
                    ),
                  );
                } else {
                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: ListView.builder(
                        scrollDirection: Axis.vertical,
                        itemCount: searchr.length,
                        itemBuilder: (context, index) {
                          final now = searchr[index];
                          _scrollController.addListener(() {
                            if (_scrollController.position.pixels ==
                                _scrollController.position.maxScrollExtent) {
                              if (searchr.isEmpty) {
                                setState(() {
                                  Text('No more data');
                                });
                              }
                            }
                          });
                          return Padding(
                            padding: const EdgeInsets.fromLTRB(10, 10, 10, 1),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Details(
                                            id: searchr[index].id.toString(),
                                            poster: searchr[index]
                                                .posterPath
                                                .toString(),
                                            date: searchr[index]
                                                .releaseDate
                                                .toString(),
                                            title: searchr[index]
                                                .originalTitle
                                                .toString(),
                                            overview: searchr[index]
                                                .overview
                                                .toString(),
                                            language: searchr[index]
                                                .originalLanguage
                                                .toString(),
                                            backdrop: searchr[index]
                                                .backdropPath
                                                .toString())));
                              },
                              child: Material(
                                borderRadius: BorderRadius.circular(15),
                                elevation: 3,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      right: 5, left: 5, top: 0),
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
                                                  'https://image.tmdb.org/t/p/original/${now.posterPath}',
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
                                                  (context, url, error) => Icon(
                                                Icons.broken_image,
                                                color: Colors.black26,
                                                size: 90,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 110, top: 5, right: 80),
                                          child: Text(
                                            searchr[index]
                                                .originalTitle
                                                .toString(),
                                            style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w900,
                                                fontStyle: FontStyle.italic),
                                            maxLines: 2,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 110, top: 92, bottom: 5),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.calendar_month,
                                                size: 15,
                                                color: Colors.purple.shade300,
                                              ),
                                              Text(
                                                searchr[index]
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
                                                padding: const EdgeInsets.only(
                                                    left: 27, top: 2),
                                                child: Text(
                                                  searchr[index]
                                                      .voteAverage
                                                      .toString(),
                                                  style: const TextStyle(
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w900),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 32,
                                          width: 32,
                                          child: CircleAvatar(
                                            backgroundColor: Colors.black54,
                                            child: PopupMenuButton<String>(
                                                onSelected: (String value) {
                                                  setState(() {});
                                                },
                                                itemBuilder: (BuildContext
                                                        context) =>
                                                    <PopupMenuEntry<String>>[
                                                      PopupMenuItem<String>(
                                                        onTap: () {
                                                          Utilities()
                                                              .ToastMessage();
                                                          final data = MoviesWatchlistModel(
                                                              id: searchr[index]
                                                                  .id!
                                                                  .toInt(),
                                                              originalTitle: searchr[
                                                                      index]
                                                                  .originalTitle
                                                                  .toString(),
                                                              overView: searchr[
                                                                      index]
                                                                  .overview
                                                                  .toString(),
                                                              date: searchr[
                                                                      index]
                                                                  .releaseDate
                                                                  .toString(),
                                                              originalLanguage:
                                                                  searchr[index]
                                                                      .originalLanguage
                                                                      .toString(),
                                                              backdropPath:
                                                                  searchr[index]
                                                                      .backdropPath
                                                                      .toString(),
                                                              posterPath:
                                                                  searchr[index]
                                                                      .posterPath
                                                                      .toString(),
                                                              voteAverage:
                                                                  searchr[index]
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
                                                                      .all(8.0),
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
                                                              id: searchr[index]
                                                                  .id!
                                                                  .toInt(),
                                                              originalTitle:
                                                                  searchr[index]
                                                                      .originalTitle
                                                                      .toString(),
                                                              overView: searchr[
                                                                      index]
                                                                  .overview
                                                                  .toString(),
                                                              datem: searchr[
                                                                      index]
                                                                  .releaseDate
                                                                  .toString(),
                                                              orignalLanguage:
                                                                  searchr[index]
                                                                      .originalLanguage
                                                                      .toString(),
                                                              backdropPath:
                                                                  searchr[index]
                                                                      .backdropPath
                                                                      .toString(),
                                                              posterPath:
                                                                  searchr[index]
                                                                      .posterPath
                                                                      .toString(),
                                                              votem: searchr[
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
                                                            Icon(
                                                                Icons.favorite),
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(8.0),
                                                              child: Text(
                                                                  'Add to Favorite'),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                child: Align(
                                                  alignment: Alignment.topLeft,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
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
                          );
                        }),
                  );
                }
              })),
    );
  }

  ///for showing banner ads
  BannerAd? _bannerAd;
  bool AdLoaded = false;

  final adUnitId = 'ca-app-pub-5494343373330413/4193581557';
}
