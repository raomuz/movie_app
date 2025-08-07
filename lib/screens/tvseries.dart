import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:http/http.dart' as http;
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:movie_app1/screens/bottom_navigation.dart';
import 'package:movie_app1/screens/seriesdetails%20screen.dart';
import 'package:movie_app1/screens/seriessearchresult.dart';

import '../Models/tvseriesmodel.dart';

class TvSeries extends StatefulWidget {
  const TvSeries({super.key});
  @override
  State<TvSeries> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<TvSeries> {
  String query = '';
  bool isloading = false;
  final _searchController = SearchController();
  final _upscrollController = ScrollController();
  final _nowscrollController = ScrollController();
  final _popscrollController = ScrollController();
  final _ratescrollController = ScrollController();
  final CarouselController _carouselController = CarouselController();
  int _page = 3;
  List<Results> upcomingmodeldata = [];
  List<Results> nowmodeldata = [];
  List<Results> popularmodeldata = [];
  List<Results> ratedmodeldata = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'TV Series',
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
        body: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 30, left: 25, right: 25),
              child: SearchBar(
                  textInputAction: TextInputAction.search,
                  hintText: 'Search Series...',
                  keyboardType: TextInputType.text,
                  controller: _searchController,
                  onSubmitted: (text) {
                    query = text;
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                SearchSeriesResult(myquery: query)));
                  },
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
                                    builder: (context) => SearchSeriesResult(
                                          myquery: query,
                                        )));
                          },
                          child: const Icon(
                            Icons.search,
                          )),
                    ),
                  ]),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 8, left: 8),
              child: Text(
                'Airing Today',
                style: TextStyle(
                    fontSize: 23,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w900),
              ),
            ),
            FutureBuilder(
                future: getdata(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Center(
                        child: LoadingAnimationWidget.flickr(
                            leftDotColor: Colors.yellowAccent,
                            rightDotColor: Colors.red,
                            size: 25));
                  } else if (upcomingmodeldata.isEmpty) {
                    return Center(
                      child: Text(
                        'No data Found',
                      ),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: SizedBox(
                          height: 210,
                          child: CarouselSlider.builder(
                            carouselController: _carouselController,
                            options: CarouselOptions(
                                aspectRatio: 18 / 29,
                                viewportFraction: 0.8,
                                initialPage: 9,
                                enableInfiniteScroll: true,
                                reverse: false,
                                autoPlay: true,
                                autoPlayInterval: const Duration(seconds: 3),
                                autoPlayAnimationDuration:
                                    const Duration(milliseconds: 800),
                                autoPlayCurve: Curves.fastOutSlowIn,
                                enlargeCenterPage: true,
                                enlargeFactor: 0.4,
                                height: 400.0),
                            itemCount: upcomingmodeldata.length,
                            itemBuilder: (context, index, realindex) {
                              final up = upcomingmodeldata[index];
                              _upscrollController.addListener(() {
                                if (_upscrollController.position.pixels ==
                                    _upscrollController
                                        .position.maxScrollExtent) {
                                  setState(() {
                                    _page++;
                                  });
                                  if (upcomingmodeldata.isNotEmpty) {
                                    getdata();
                                  } else {
                                    isloading = false;
                                  }
                                }
                              });
                              return ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => SeriesDetails(
                                                  id: upcomingmodeldata[index]
                                                      .id!
                                                      .toInt(),
                                                  poster:
                                                      upcomingmodeldata[index]
                                                          .posterPath
                                                          .toString(),
                                                  date: upcomingmodeldata[index]
                                                      .firstAirDate
                                                      .toString(),
                                                  title:
                                                      upcomingmodeldata[index]
                                                          .name
                                                          .toString(),
                                                  overview:
                                                      upcomingmodeldata[index]
                                                          .overview
                                                          .toString(),
                                                  language:
                                                      upcomingmodeldata[index]
                                                          .originalLanguage
                                                          .toString(),
                                                  backdrop:
                                                      upcomingmodeldata[index]
                                                          .backdropPath
                                                          .toString(),
                                                  vote: upcomingmodeldata[index]
                                                      .voteAverage!
                                                      .toDouble(),
                                                )));
                                  },
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        'https://image.tmdb.org/t/p/original/${up.posterPath}',
                                    imageBuilder: (context, imageProvider) =>
                                        Container(
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                            image: imageProvider,
                                            fit: BoxFit.fill,
                                            colorFilter: const ColorFilter.mode(
                                                Colors.white,
                                                BlendMode.colorBurn)),
                                      ),
                                    ),
                                    placeholder: (context, url) => Center(
                                        child: LoadingAnimationWidget.flickr(
                                            leftDotColor: Colors.yellowAccent,
                                            rightDotColor: Colors.red,
                                            size: 15)),
                                    errorWidget: (context, url, error) =>
                                        const Center(
                                            child: Icon(Icons.error_outline)),
                                  ),
                                ),
                              );
                            },
                          )),
                    );
                  }
                }),
            const Padding(
              padding: EdgeInsets.only(top: 10, left: 8),
              child: Text(
                'On The Air',
                style: TextStyle(
                    fontSize: 23,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w900),
              ),
            ),
            FutureBuilder(
                future: getrated(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Center(
                        child: LoadingAnimationWidget.flickr(
                            leftDotColor: Colors.yellowAccent,
                            rightDotColor: Colors.red,
                            size: 25));
                  } else if (ratedmodeldata.isEmpty) {
                    return Center(
                      child: Text(
                        'No data Found',
                      ),
                    );
                  } else {
                    return Padding(
                        padding: const EdgeInsets.only(top: 15),
                        child: Material(
                          child: SizedBox(
                              height: 300,
                              child: ListView.builder(
                                  controller: _ratescrollController,
                                  physics: const BouncingScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: ratedmodeldata.length,
                                  itemBuilder: (context, index) {
                                    final movie = ratedmodeldata[index];
                                    _ratescrollController.addListener(() {
                                      if (_ratescrollController
                                              .position.pixels ==
                                          _ratescrollController
                                              .position.maxScrollExtent) {
                                        setState(() {
                                          _page++;
                                        });
                                        if (ratedmodeldata.isNotEmpty) {
                                          getrated();
                                        } else {
                                          isloading = false;
                                        }
                                      }
                                    });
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
                                                          builder: (context) =>
                                                              SeriesDetails(
                                                                id: ratedmodeldata[
                                                                        index]
                                                                    .id!
                                                                    .toInt(),
                                                                poster: ratedmodeldata[
                                                                        index]
                                                                    .posterPath
                                                                    .toString(),
                                                                date: ratedmodeldata[
                                                                        index]
                                                                    .firstAirDate
                                                                    .toString(),
                                                                title: ratedmodeldata[
                                                                        index]
                                                                    .name
                                                                    .toString(),
                                                                overview: ratedmodeldata[
                                                                        index]
                                                                    .overview
                                                                    .toString(),
                                                                language: ratedmodeldata[
                                                                        index]
                                                                    .originalLanguage
                                                                    .toString(),
                                                                backdrop: ratedmodeldata[
                                                                        index]
                                                                    .backdropPath
                                                                    .toString(),
                                                                vote: ratedmodeldata[
                                                                        index]
                                                                    .voteAverage!
                                                                    .toDouble(),
                                                              )));
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              22),
                                                      color: Colors.black38),
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 70),
                                                  width: 160,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            22),
                                                    child: CachedNetworkImage(
                                                      imageUrl:
                                                          'https://image.tmdb.org/t/p/original/${movie.posterPath}',
                                                      imageBuilder: (context,
                                                              imageProvider) =>
                                                          Container(
                                                        decoration:
                                                            BoxDecoration(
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
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          const Center(
                                                              child: Icon(Icons
                                                                  .error_outline)),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 235),
                                              child: Container(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 10),
                                                  height: 40,
                                                  width: 150,
                                                  alignment:
                                                      Alignment.bottomLeft,
                                                  child: Text(
                                                    ratedmodeldata[index]
                                                        .name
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
                                              padding: const EdgeInsets.only(
                                                  top: 280),
                                              child: Container(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 17),
                                                  height: 20,
                                                  width: 150,
                                                  alignment:
                                                      Alignment.bottomLeft,
                                                  child: Row(
                                                    children: [
                                                      Icon(
                                                        Icons.calendar_month,
                                                        size: 15,
                                                        color: Colors
                                                            .purple.shade300,
                                                      ),
                                                      Text(
                                                        ratedmodeldata[index]
                                                            .firstAirDate
                                                            .toString(),
                                                        textAlign:
                                                            TextAlign.left,
                                                        maxLines: 1,
                                                        style: const TextStyle(
                                                            fontWeight:
                                                                FontWeight.w900,
                                                            fontSize: 12),
                                                      ),
                                                    ],
                                                  )),
                                            ),
                                          ],
                                        ));
                                  })),
                        ));
                  }
                }),
            const Padding(
              padding: EdgeInsets.only(top: 10, left: 8),
              child: Text(
                'Popular',
                style: TextStyle(
                    fontSize: 23,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w900),
              ),
            ),
            FutureBuilder(
                future: getpopular(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Center(
                        child: LoadingAnimationWidget.flickr(
                            leftDotColor: Colors.yellowAccent,
                            rightDotColor: Colors.red,
                            size: 25));
                  } else if (popularmodeldata.isEmpty) {
                    return Center(
                      child: Text(
                        'No data Found',
                      ),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: SizedBox(
                        height: 300,
                        child: ListView.builder(
                            controller: _popscrollController,
                            physics: const BouncingScrollPhysics(),
                            scrollDirection: Axis.horizontal,
                            itemCount: popularmodeldata.length,
                            itemBuilder: (context, index) {
                              final pop = popularmodeldata[index];
                              _popscrollController.addListener(() {
                                if (_popscrollController.position.pixels ==
                                    _popscrollController
                                        .position.maxScrollExtent) {
                                  setState(() {
                                    _page++;
                                  });
                                  if (popularmodeldata.isNotEmpty) {
                                    getpopular();
                                  } else {
                                    isloading = false;
                                  }
                                }
                              });
                              return Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(5, 0, 10, 0),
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
                                                    builder:
                                                        (context) =>
                                                            SeriesDetails(
                                                              id: popularmodeldata[
                                                                      index]
                                                                  .id!
                                                                  .toInt(),
                                                              poster:
                                                                  popularmodeldata[
                                                                          index]
                                                                      .posterPath
                                                                      .toString(),
                                                              date: popularmodeldata[
                                                                      index]
                                                                  .firstAirDate
                                                                  .toString(),
                                                              title:
                                                                  popularmodeldata[
                                                                          index]
                                                                      .name
                                                                      .toString(),
                                                              overview:
                                                                  popularmodeldata[
                                                                          index]
                                                                      .overview
                                                                      .toString(),
                                                              language: popularmodeldata[
                                                                      index]
                                                                  .originalLanguage
                                                                  .toString(),
                                                              backdrop:
                                                                  popularmodeldata[
                                                                          index]
                                                                      .backdropPath
                                                                      .toString(),
                                                              vote: popularmodeldata[
                                                                      index]
                                                                  .voteAverage!
                                                                  .toDouble(),
                                                            )));
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.only(
                                                bottom: 70),
                                            width: 160,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(22),
                                                color: Colors.black38),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(22),
                                              child: CachedNetworkImage(
                                                imageUrl:
                                                    'https://image.tmdb.org/t/p/original/${pop.posterPath}',
                                                imageBuilder:
                                                    (context, imageProvider) =>
                                                        Container(
                                                  decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                        image: imageProvider,
                                                        fit: BoxFit.cover,
                                                        colorFilter:
                                                            const ColorFilter
                                                                .mode(
                                                                Colors.white,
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
                                                    const Center(
                                                        child: Icon(Icons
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
                                            padding:
                                                const EdgeInsets.only(left: 10),
                                            height: 40,
                                            width: 150,
                                            alignment: Alignment.bottomLeft,
                                            child: Text(
                                              popularmodeldata[index]
                                                  .name
                                                  .toString(),
                                              textAlign: TextAlign.left,
                                              maxLines: 2,
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 15),
                                            )),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(top: 280),
                                        child: Container(
                                            padding:
                                                const EdgeInsets.only(left: 17),
                                            height: 20,
                                            width: 150,
                                            alignment: Alignment.bottomLeft,
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.calendar_month,
                                                  size: 15,
                                                  color: Colors.purple.shade300,
                                                ),
                                                Text(
                                                  popularmodeldata[index]
                                                      .firstAirDate
                                                      .toString(),
                                                  textAlign: TextAlign.left,
                                                  maxLines: 1,
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 12),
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
            const Padding(
              padding: EdgeInsets.only(top: 10, left: 8),
              child: Text(
                'Top Rated',
                style: TextStyle(
                    fontSize: 23,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w900),
              ),
            ),
            FutureBuilder(
                future: getNow(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Center(
                        child: LoadingAnimationWidget.flickr(
                            leftDotColor: Colors.yellowAccent,
                            rightDotColor: Colors.red,
                            size: 25));
                  } else if (nowmodeldata.isEmpty) {
                    return Center(
                      child: Text(
                        'No data Found',
                      ),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: Material(
                        borderRadius: BorderRadius.circular(22),
                        child: SizedBox(
                          height: 300,
                          child: ListView.builder(
                              controller: _nowscrollController,
                              physics: const BouncingScrollPhysics(),
                              scrollDirection: Axis.horizontal,
                              itemCount: nowmodeldata.length,
                              itemBuilder: (context, index) {
                                final top = nowmodeldata[index];
                                _nowscrollController.addListener(() {
                                  if (_nowscrollController.position.pixels ==
                                      _nowscrollController
                                          .position.maxScrollExtent) {
                                    setState(() {
                                      _page++;
                                    });
                                    if (nowmodeldata.isNotEmpty) {
                                      getNow();
                                    } else {
                                      isloading = false;
                                    }
                                  }
                                });
                                return Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(5, 0, 10, 0),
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
                                                      builder:
                                                          (context) =>
                                                              SeriesDetails(
                                                                id: nowmodeldata[
                                                                        index]
                                                                    .id!
                                                                    .toInt(),
                                                                poster: nowmodeldata[
                                                                        index]
                                                                    .posterPath
                                                                    .toString(),
                                                                date: nowmodeldata[
                                                                        index]
                                                                    .firstAirDate
                                                                    .toString(),
                                                                title: nowmodeldata[
                                                                        index]
                                                                    .name
                                                                    .toString(),
                                                                overview: nowmodeldata[
                                                                        index]
                                                                    .overview
                                                                    .toString(),
                                                                language: nowmodeldata[
                                                                        index]
                                                                    .originalLanguage
                                                                    .toString(),
                                                                backdrop: nowmodeldata[
                                                                        index]
                                                                    .backdropPath
                                                                    .toString(),
                                                                vote: nowmodeldata[
                                                                        index]
                                                                    .voteAverage!
                                                                    .toDouble(),
                                                              )));
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                  bottom: 70),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(22),
                                                  color: Colors.black38),
                                              width: 160,
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(22),
                                                child: CachedNetworkImage(
                                                  imageUrl:
                                                      'https://image.tmdb.org/t/p/original/${top.posterPath}',
                                                  imageBuilder: (context,
                                                          imageProvider) =>
                                                      Container(
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                          image: imageProvider,
                                                          fit: BoxFit.cover,
                                                          colorFilter:
                                                              const ColorFilter
                                                                  .mode(
                                                                  Colors.white,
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
                                                      const Center(
                                                          child: Icon(Icons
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
                                                ratedmodeldata[index]
                                                    .name
                                                    .toString(),
                                                textAlign: TextAlign.left,
                                                maxLines: 2,
                                                style: const TextStyle(
                                                    fontWeight: FontWeight.w900,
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
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.calendar_month,
                                                    size: 15,
                                                    color:
                                                        Colors.purple.shade300,
                                                  ),
                                                  Text(
                                                    ratedmodeldata[index]
                                                        .firstAirDate
                                                        .toString(),
                                                    textAlign: TextAlign.left,
                                                    maxLines: 1,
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
                      ),
                    );
                  }
                }),
            Container(
              height: 40,
              child: AdWidget(
                ad: BannerAd(
                    size: AdSize.banner,
                    adUnitId: adUnitId,
                    listener: BannerAdListener(onAdLoaded: (ad) {
                      setState(() {
                        AdLoaded = true;
                      });
                    }, onAdFailedToLoad: (ad, error) {
                      ad.dispose();
                    }),
                    request: AdRequest())
                  ..load(),
              ),
            )
          ],
        ));
  }

  Future<List<Results>> getdata() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/tv/airing_today?api_key=68f61d3009b34b74785c35926627fa00'),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['results']) {
        upcomingmodeldata.add(Results.fromJson(i));
      }
      return upcomingmodeldata;
    } else {
      return upcomingmodeldata;
    }
  }

  Future<List<Results>> getNow() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/tv/top_rated?api_key=68f61d3009b34b74785c35926627fa00'),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['results']) {
        nowmodeldata.add(Results.fromJson(i));
      }
      return nowmodeldata;
    } else {
      return nowmodeldata;
    }
  }

  Future<List<Results>> getpopular() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/tv/popular?api_key=68f61d3009b34b74785c35926627fa00'),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['results']) {
        popularmodeldata.add(Results.fromJson(i));
      }
      return popularmodeldata;
    } else {
      return popularmodeldata;
    }
  }

  Future<List<Results>> getrated() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/tv/on_the_air?api_key=68f61d3009b34b74785c35926627fa00&page=$_page&language=en-US'),
    );
    var data = jsonDecode(response.body.toString());
    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data['results']) {
        ratedmodeldata.add(Results.fromJson(i));
      }
      return ratedmodeldata;
    } else {
      return ratedmodeldata;
    }
  }

  bool AdLoaded = false;

  final adUnitId = 'ca-app-pub-5494343373330413/4193581557';
}
