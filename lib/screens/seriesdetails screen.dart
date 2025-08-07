import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:http/http.dart' as http;
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:movie_app1/Models/hive_database_model.dart';
import 'package:movie_app1/Models/imagesmodel.dart';
import 'package:movie_app1/Models/tvseriesmodel.dart' as simi;
import 'package:movie_app1/box/tv_favoritelist_boxes.dart';
import 'package:movie_app1/screens/videoplaying.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../Models/videomodel.dart';
import '../box/tv_watchlist_boxes.dart';
import '../utils/utilities.dart';

class SeriesDetails extends StatefulWidget {
  final int id;
  final double vote;
  final String poster, date, title, overview, language, backdrop;
  const SeriesDetails(
      {required this.id,
      required this.poster,
      required this.date,
      required this.title,
      required this.overview,
      required this.language,
      required this.backdrop,
      required this.vote,
      super.key});
  @override
  State<SeriesDetails> createState() => _DetailsState();
}

class _DetailsState extends State<SeriesDetails> {
  final _scrollController = ScrollController();
  bool isLoadAd = false;
  List<Results> videos = [];
  List<Backdrops> images = [];
  List<simi.Results> similar = [];
  Future<List<Results>> getvideos() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/tv/${widget.id}/videos?api_key=68f61d3009b34b74785c35926627fa00'),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body.toString());

      for (Map<String, dynamic> i in data['results']) {
        videos.add(Results.fromJson(i));
      }
      return videos;
    } else {
      return videos;
    }
  }

  Future<List<Backdrops>> getseriesimages() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/tv/${widget.id}/images?api_key=68f61d3009b34b74785c35926627fa00'),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body.toString());

      for (Map<String, dynamic> i in data['backdrops']) {
        images.add(Backdrops.fromJson(i));
        print(i);
      }
      return images;
    } else {
      return images;
    }
  }

  Future<List<simi.Results>> getsimilarseries() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/tv/${widget.id}/similar?api_key=68f61d3009b34b74785c35926627fa00'),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body.toString());

      for (Map<String, dynamic> i in data['results']) {
        similar.add(simi.Results.fromJson(i));
      }
      return similar;
    } else {
      return similar;
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double screenWidth = mediaQuery.size.width;
    double screenHeight = mediaQuery.size.height;
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(),
        home: Scaffold(
          appBar: AppBar(
            title: Text(
              'Details',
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
                    loadAd();
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.arrow_back_ios_rounded,
                  ),
                ),
              ),
            ),
          ),
          body: Scrollbar(
            child: ListView(
              children: [
                Container(
                  height: screenHeight * 0.6,
                  decoration: const BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(9),
                          bottomLeft: Radius.circular(9))),
                  child: Stack(
                    children: [
                      CachedNetworkImage(
                        imageUrl:
                            'https://image.tmdb.org/t/p/original/${widget.poster}',
                        imageBuilder: (context, imageProvider) => ClipRRect(
                          borderRadius: const BorderRadius.only(
                              bottomRight: Radius.circular(9),
                              bottomLeft: Radius.circular(9)),
                          child: Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: imageProvider,
                                  fit: BoxFit.fill,
                                  colorFilter: const ColorFilter.mode(
                                      Colors.white, BlendMode.colorBurn)),
                            ),
                          ),
                        ),
                        placeholder: (context, url) =>
                            const Center(child: CircularProgressIndicator()),
                        errorWidget: (context, url, error) => const Icon(
                          Icons.camera_alt_outlined,
                          size: 50,
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: screenHeight * 0.2,
                          color: Colors.black54,
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 25, left: 10),
                                child: Container(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    maxLines: 2,
                                    widget.title,
                                    style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.w900,
                                        fontStyle: FontStyle.italic),
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 10, left: 10),
                                child: Container(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    'Language : ${widget.language}',
                                    style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w900,
                                        fontStyle: FontStyle.italic),
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 5, left: 10),
                                child: Container(
                                  alignment: Alignment.topLeft,
                                  child: Row(
                                    children: [
                                      Icon(Icons.calendar_month,
                                          color: Colors.purple),
                                      Text(
                                        widget.date,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w900,
                                            fontStyle: FontStyle.italic),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  height: screenHeight * 0.06,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                            onPressed: () {
                              Utilities().ToastMessage();
                              final data = TvWatchlistModel(
                                  posterPath: widget.poster,
                                  date: widget.date,
                                  originalTitle: widget.title,
                                  overView: widget.overview,
                                  originalLanguage: widget.language,
                                  backdropPath: widget.backdrop,
                                  id: widget.id,
                                  voteAverage: widget.vote);
                              final box = TvWatchlistBoxes.getwatchlisttv();
                              box.add(data);
                              data.save();
                            },
                            child: Row(
                              children: [
                                Icon(Icons.video_collection),
                                Text(' Add to Watchlist')
                              ],
                            )),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                            onPressed: () {
                              Utilities().ToastMessage();
                              final data = TvFavoritelistModel(
                                  posterPath: widget.poster,
                                  date: widget.date,
                                  originalTitle: widget.title,
                                  overView: widget.overview,
                                  originalLanguage: widget.language,
                                  backdropPath: widget.backdrop,
                                  id: widget.id,
                                  voteAverage: widget.vote);
                              final box = TvFavoriteBoxes.getfavoritetv();
                              box.add(data);
                              data.save();
                            },
                            child: Row(
                              children: [
                                Icon(Icons.favorite),
                                Text(' Add to Favorite')
                              ],
                            )),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 25),
                  child: SizedBox(
                    // height:300 ,
                    child: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          Text(
                            widget.overview,
                            maxLines: 100,
                            style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                fontStyle: FontStyle.italic),
                            selectionColor: Colors.green,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 15, top: 0, bottom: 5),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Videos',
                      style: TextStyle(
                          fontSize: 23,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
                FutureBuilder(
                    future: getvideos(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return Center(
                            child: LoadingAnimationWidget.flickr(
                                leftDotColor: Colors.yellowAccent,
                                rightDotColor: Colors.red,
                                size: 25));
                      } else if (videos.isEmpty) {
                        return Center(
                            child: Text(
                          'No Trailers Found',
                          style: TextStyle(color: Colors.yellowAccent),
                        ));
                      } else {
                        return Material(
                          borderRadius: BorderRadius.circular(15),
                          child: Container(
                            padding: EdgeInsets.fromLTRB(10, 0, 10, 10),
                            height: 200,
                            child: ListView.builder(
                                physics: const BouncingScrollPhysics(),
                                scrollDirection: Axis.horizontal,
                                itemCount: videos.length,
                                itemBuilder: (context, index) {
                                  YoutubePlayerController _controller =
                                      YoutubePlayerController(
                                    initialVideoId:
                                        videos[index].key.toString(),
                                    flags: YoutubePlayerFlags(
                                      autoPlay: false,
                                      hideControls: true,
                                      mute: false,
                                      forceHD: true,
                                      disableDragSeek: true,
                                      loop: false,
                                    ),
                                  );
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                        top: 10, left: 5, right: 10, bottom: 0),
                                    child: Center(
                                      child: Container(
                                        height: 400,
                                        width: 300,
                                        child: InkWell(
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        VideoPlaying(
                                                          id: videos[index]
                                                              .key
                                                              .toString(),
                                                        )));
                                            SnackBar(
                                              content: Text('Please Wait'),
                                            );
                                          },
                                          child: Center(
                                            child: YoutubePlayer(
                                              aspectRatio: 16 / 10,
                                              thumbnail: Text(
                                                '',
                                                maxLines: 2,
                                              ),
                                              controller: _controller,
                                              showVideoProgressIndicator: true,
                                              width: screenWidth,
                                              progressIndicatorColor:
                                                  Colors.amber,
                                              progressColors:
                                                  const ProgressBarColors(
                                                playedColor:
                                                    Colors.yellowAccent,
                                                handleColor: Colors.amberAccent,
                                              ),
                                              onReady: () {},
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                          ),
                        );
                      }
                    }),
                const Padding(
                  padding: EdgeInsets.only(
                    left: 15,
                    bottom: 20,
                  ),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      'Photos',
                      style: TextStyle(
                          fontSize: 23,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
                FutureBuilder(
                    future: getseriesimages(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return Center(
                            child: LoadingAnimationWidget.flickr(
                                leftDotColor: Colors.yellowAccent,
                                rightDotColor: Colors.red,
                                size: 25));
                      } else if (images.isEmpty) {
                        return Center(
                            child: Text(
                          'No Images Found',
                          style: TextStyle(color: Colors.yellowAccent),
                        ));
                      } else {
                        return Container(
                          height: 220,
                          padding: EdgeInsets.fromLTRB(10, 0, 10, 30),
                          child: ListView.builder(
                              itemCount: images.length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                final img = images[index];
                                return Stack(
                                  children: [
                                    SizedBox(
                                      height: 220,
                                      width: 370,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 5,
                                            top: 0,
                                            right: 10,
                                            bottom: 0),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(25),
                                          child: CachedNetworkImage(
                                            imageUrl:
                                                'https://image.tmdb.org/t/p/original/${img.filePath}',
                                            placeholder: (context, url) =>
                                                Center(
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
                                                    const Icon(
                                              Icons.camera_alt_outlined,
                                              size: 50,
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
                const Padding(
                  padding: EdgeInsets.only(top: 10, left: 8, bottom: 30),
                  child: Text(
                    'Similar Series',
                    style: TextStyle(
                        fontSize: 23,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w900),
                  ),
                ),
                FutureBuilder(
                    future: getsimilarseries(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                        return Center(
                            child: LoadingAnimationWidget.flickr(
                                leftDotColor: Colors.yellowAccent,
                                rightDotColor: Colors.red,
                                size: 25));
                      } else if (similar.isEmpty) {
                        return Center(
                          child: Text(
                            'No data Found',
                            style: TextStyle(color: Colors.yellowAccent),
                          ),
                        );
                      } else {
                        return Padding(
                          padding: const EdgeInsets.only(top: 0),
                          child: SizedBox(
                            height: 300,
                            child: ListView.builder(
                                controller: _scrollController,
                                physics: const BouncingScrollPhysics(),
                                scrollDirection: Axis.horizontal,
                                itemCount: similar.length,
                                itemBuilder: (context, index) {
                                  final pop = similar[index];
                                  return Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                          5, 0, 10, 0),
                                      child: Stack(
                                        children: [
                                          Material(
                                            elevation: 12,
                                            shadowColor: Colors.black,
                                            child: InkWell(
                                              onTap: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) => SeriesDetails(
                                                            id: similar[index]
                                                                .id!
                                                                .toInt(),
                                                            poster:
                                                                similar[index]
                                                                    .posterPath
                                                                    .toString(),
                                                            date: similar[index]
                                                                .firstAirDate
                                                                .toString(),
                                                            title: similar[index]
                                                                .originalName
                                                                .toString(),
                                                            overview:
                                                                similar[index]
                                                                    .overview
                                                                    .toString(),
                                                            language: similar[
                                                                    index]
                                                                .originalLanguage
                                                                .toString(),
                                                            backdrop:
                                                                similar[index]
                                                                    .backdropPath
                                                                    .toString(),
                                                            vote: similar[index]
                                                                .voteAverage!
                                                                .toDouble())));
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                    bottom: 70),
                                                width: 160,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            22),
                                                    color: Colors.black38),
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(22),
                                                  child: CachedNetworkImage(
                                                    imageUrl:
                                                        'https://image.tmdb.org/t/p/original/${pop.posterPath}',
                                                    imageBuilder: (context,
                                                            imageProvider) =>
                                                        Container(
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                            image:
                                                                imageProvider,
                                                            fit: BoxFit.cover,
                                                            colorFilter:
                                                                const ColorFilter
                                                                    .mode(
                                                                    Colors
                                                                        .white,
                                                                    BlendMode
                                                                        .colorBurn)),
                                                      ),
                                                    ),
                                                    placeholder: (context, url) => Center(
                                                        child: LoadingAnimationWidget
                                                            .flickr(
                                                                leftDotColor: Colors
                                                                    .yellowAccent,
                                                                rightDotColor:
                                                                    Colors.red,
                                                                size: 15)),
                                                    errorWidget: (context, url,
                                                            error) =>
                                                        Center(
                                                            child: const Icon(Icons
                                                                .error_outline)),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 235),
                                            child: Container(
                                                padding: const EdgeInsets.only(
                                                    left: 10),
                                                height: 40,
                                                width: 150,
                                                alignment: Alignment.bottomLeft,
                                                child: Text(
                                                  similar[index]
                                                      .originalName
                                                      .toString(),
                                                  textAlign: TextAlign.left,
                                                  maxLines: 2,
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 15),
                                                )),
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 280),
                                            child: Container(
                                                padding: const EdgeInsets.only(
                                                    left: 17),
                                                height: 20,
                                                width: 150,
                                                alignment: Alignment.bottomLeft,
                                                child: Text(
                                                  similar[index]
                                                      .firstAirDate
                                                      .toString(),
                                                  textAlign: TextAlign.left,
                                                  maxLines: 1,
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 12,
                                                      color: Colors.yellow),
                                                )),
                                          ),
                                        ],
                                      ));
                                }),
                          ),
                        );
                      }
                    }),
              ],
            ),
          ),
        )
        //   ),
        );
  }

  ///for showing interstitial ads
  InterstitialAd? _interstitialAd;

  // TODO: replace this test ad unit with your own ad unit.
  final adUnitId = 'ca-app-pub-5494343373330413/1778321149';

  /// Loads an interstitial ad.
  void loadAd() {
    InterstitialAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          // Called when an ad is successfully received.
          onAdLoaded: (ad) {
            debugPrint('$ad loaded.');
            // Keep a reference to the ad so you can show it later.
            _interstitialAd = ad;
            _interstitialAd!.show();
          },
          // Called when an ad request failed.
          onAdFailedToLoad: (LoadAdError error) {
            debugPrint('InterstitialAd failed to load: $error');
          },
        ));
  }
}
