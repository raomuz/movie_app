import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:http/http.dart' as http;
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:movie_app1/Models/upcomingmodel.dart' as similarv;
import 'package:movie_app1/screens/videoplaying.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../Models/imagesmodel.dart';
import '../Models/videomodel.dart' as videosm;

class Details extends StatefulWidget {
  final String poster, date, title, overview, language, backdrop, id;
  const Details(
      {required this.id,
      required this.poster,
      required this.date,
      required this.title,
      required this.overview,
      required this.language,
      required this.backdrop,
      super.key});
  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  bool isLoadAd = false;
  final _scrollController = ScrollController();
  List<dynamic> watchlist = [];
  List<videosm.Results> videos = [];
  List<similarv.Results> similar = [];
  List<Backdrops> images = [];

  Future<List<videosm.Results>> getvideos() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/movie/${widget.id}/videos?api_key=68f61d3009b34b74785c35926627fa00&language=en-US'),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body.toString());

      for (Map<String, dynamic> i in data['results']) {
        videos.add(videosm.Results.fromJson(i));
      }
      return videos;
    } else {
      return videos;
    }
  }

  Future<List<Backdrops>> getimages() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/movie/${widget.id}/images?api_key=68f61d3009b34b74785c35926627fa00'),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body.toString());

      for (Map<String, dynamic> i in data['backdrops']) {
        images.add(Backdrops.fromJson(i));
      }
      return images;
    } else {
      return images;
    }
  }

  Future<List<similarv.Results>> getsimilar() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/movie/${widget.id}/similar?api_key=68f61d3009b34b74785c35926627fa00'),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body.toString());

      for (Map<String, dynamic> i in data['results']) {
        similar.add(similarv.Results.fromJson(i));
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
              children: <Widget>[
                Container(
                  height: screenHeight * 0.6,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(20),
                          bottomLeft: Radius.circular(20))),
                  child: Stack(
                    children: <Widget>[
                      CachedNetworkImage(
                        imageUrl:
                            'https://image.tmdb.org/t/p/original/${widget.poster}',
                        imageBuilder: (context, imageProvider) => ClipRRect(
                          borderRadius: const BorderRadius.only(
                              bottomRight: Radius.circular(20),
                              bottomLeft: Radius.circular(20)),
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
                        placeholder: (context, url) => Center(
                            child: LoadingAnimationWidget.flickr(
                                leftDotColor: Colors.yellowAccent,
                                rightDotColor: Colors.red,
                                size: 25)),
                        errorWidget: (context, url, error) => Center(
                          child: const Icon(
                            Icons.broken_image_outlined,
                            size: 70,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: 150,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                20,
                              ),
                              color: Colors.black54),
                          alignment: Alignment.topLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(left: 20, top: 20),
                                  child: Text(
                                    maxLines: 2,
                                    widget.title,
                                    style: const TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.w900,
                                        fontStyle: FontStyle.italic),
                                  ),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 10, left: 10),
                                child: Container(
                                  alignment: Alignment.bottomLeft,
                                  child: Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Icon(
                                          Icons.calendar_month,
                                          color: Colors.purple,
                                        ),
                                      ),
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
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 40, 20, 25),
                  child: SizedBox(
                    child: SingleChildScrollView(
                      physics: BouncingScrollPhysics(),
                      child: Column(
                        children: <Widget>[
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
                      'Trailers',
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
                            padding: EdgeInsets.fromLTRB(10, 5, 10, 10),
                            height: 150,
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
                                      enableCaption: false,
                                      hideThumbnail: true,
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
                                        top: 3, left: 5, right: 10, bottom: 10),
                                    child: Center(
                                      child: Container(
                                        height: 200,
                                        width: 180,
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
                                              thumbnail: Text(
                                                '',
                                                maxLines: 1,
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
                    future: getimages(),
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
                          height: 170,
                          padding: EdgeInsets.fromLTRB(10, 10, 10, 30),
                          child: ListView.builder(
                              itemCount: images.length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                final img = images[index];
                                return Stack(
                                  children: <Widget>[
                                    SizedBox(
                                      height: 150,
                                      width: 220,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 5,
                                            top: 0,
                                            right: 3,
                                            bottom: 0),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(15),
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
                  padding: EdgeInsets.only(top: 0, left: 8, bottom: 30),
                  child: Text(
                    'Similar Movies',
                    style: TextStyle(
                        fontSize: 23,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w900),
                  ),
                ),
                FutureBuilder(
                    future: getsimilar(),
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
                          'No Movies Found',
                          style: TextStyle(color: Colors.yellowAccent),
                        ));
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
                                      padding:
                                          const EdgeInsets.fromLTRB(5, 0, 2, 0),
                                      child: Stack(
                                        children: <Widget>[
                                          Material(
                                            elevation: 12,
                                            shadowColor: Colors.black,
                                            child: InkWell(
                                              onTap: () {
                                                Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) =>
                                                            Details(
                                                              id: similar[index]
                                                                  .id
                                                                  .toString(),
                                                              poster: similar[
                                                                      index]
                                                                  .posterPath
                                                                  .toString(),
                                                              date: similar[
                                                                      index]
                                                                  .releaseDate
                                                                  .toString(),
                                                              title: similar[
                                                                      index]
                                                                  .originalTitle
                                                                  .toString(),
                                                              overview: similar[
                                                                      index]
                                                                  .overview
                                                                  .toString(),
                                                              language: similar[
                                                                      index]
                                                                  .originalLanguage
                                                                  .toString(),
                                                              backdrop: similar[
                                                                      index]
                                                                  .backdropPath
                                                                  .toString(),
                                                            )));
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.only(
                                                    bottom: 90),
                                                width: 150,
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
                                          Align(
                                            alignment: Alignment.centerLeft,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 180),
                                              child: Container(
                                                padding: EdgeInsets.all(4),
                                                width: 150,
                                                child: Text(
                                                  textAlign: TextAlign.start,
                                                  similar[index]
                                                      .originalTitle
                                                      .toString(),
                                                  maxLines: 3,
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 13),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.bottomLeft,
                                            child: Container(
                                                padding: const EdgeInsets.only(
                                                    left: 10),
                                                height: 20,
                                                width: 100,
                                                alignment: Alignment.bottomLeft,
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      Icons.calendar_month,
                                                      color: Colors.purple,
                                                      size: 16,
                                                    ),
                                                    Text(
                                                      similar[index]
                                                          .releaseDate
                                                          .toString(),
                                                      textAlign: TextAlign.left,
                                                      maxLines: 2,
                                                      style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.w900,
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ],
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
