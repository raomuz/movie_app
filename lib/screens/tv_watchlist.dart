import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:movie_app1/Models/upcomingmodel.dart';
import 'package:movie_app1/box/tv_favoritelist_boxes.dart';

import '../Models/hive_database_model.dart';
import '../box/tv_watchlist_boxes.dart';
import '../utils/utilities.dart';
import 'seriesdetails screen.dart';

class TvWatchlist extends StatefulWidget {
  TvWatchlist({super.key});

  @override
  State<TvWatchlist> createState() => _MwatchlistState();
}

class _MwatchlistState extends State<TvWatchlist> {
  List<Results> upcomingmodeldata = [];
  List<String> watch = [];
  bool isloading = false;

  int page = 1;

  final _nowscrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark(),
        home: Scaffold(
          appBar: AppBar(
              title: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  'WatchList',
                  style: TextStyle(fontSize: 24),
                ),
              ),
              leading: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  margin: EdgeInsets.all(3),
                  //   padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(55)),
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Center(
                      child: Icon(
                        Icons.arrow_back_ios_rounded,
                      ),
                    ),
                  ),
                ),
              )),
          body: ValueListenableBuilder<Box<TvWatchlistModel>>(
              valueListenable: TvWatchlistBoxes.getwatchlisttv().listenable(),
              builder: (context, box, _) {
                var data = box.values.toList().cast<TvWatchlistModel>();
                if (data.isEmpty) {
                  return Center(
                      child: Padding(
                    padding: const EdgeInsets.only(top: 300),
                    child: Column(
                      children: [
                        Icon(
                          Icons.video_collection,
                          size: 70,
                        ),
                        Text('Your WatchList data is Empty'),
                      ],
                    ),
                  ));
                } else {
                  return ListView.builder(
                      reverse: true,
                      shrinkWrap: true,
                      controller: _nowscrollController,
                      scrollDirection: Axis.vertical,
                      itemCount: box.length,
                      itemBuilder: (context, index) {
                        final d = data[index];
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(10, 10, 10, 1),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SeriesDetails(
                                            id: data[index].id.toInt(),
                                            poster: data[index]
                                                .posterPath
                                                .toString(),
                                            date: data[index].date.toString(),
                                            title: data[index]
                                                .originalTitle
                                                .toString(),
                                            overview:
                                                data[index].overView.toString(),
                                            language: data[index]
                                                .originalLanguage
                                                .toString(),
                                            backdrop: data[index]
                                                .backdropPath
                                                .toString(),
                                            vote: data[index]
                                                .voteAverage!
                                                .toDouble(),
                                          )));
                            },
                            child: Material(
                              borderRadius: BorderRadius.circular(15),
                              elevation: 2,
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
                                                'https://image.tmdb.org/t/p/original/${d.posterPath}',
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
                                                    const Center(
                                              child: Icon(
                                                Icons.camera_alt_outlined,
                                                size: 40,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 110, top: 7, right: 80),
                                        child: Text(
                                          data[index].originalTitle.toString(),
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
                                              data[index].date.toString(),
                                              style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w900),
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
                                                data[index]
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
                                                        final twat = TvFavoritelistModel(
                                                            id: data[index]
                                                                .id
                                                                .toInt(),
                                                            originalTitle: data[
                                                                    index]
                                                                .originalTitle
                                                                .toString(),
                                                            overView:
                                                                data[index]
                                                                    .overView
                                                                    .toString(),
                                                            date: data[index]
                                                                .date
                                                                .toString(),
                                                            originalLanguage: data[
                                                                    index]
                                                                .originalLanguage
                                                                .toString(),
                                                            backdropPath: data[
                                                                    index]
                                                                .backdropPath
                                                                .toString(),
                                                            posterPath:
                                                                data[index]
                                                                    .posterPath
                                                                    .toString(),
                                                            voteAverage: data[
                                                                    index]
                                                                .voteAverage);
                                                        final box =
                                                            TvFavoriteBoxes
                                                                .getfavoritetv();
                                                        box.add(twat);
                                                        twat.save();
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
                                                                'Add to Favoritelist'),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    PopupMenuItem<String>(
                                                      onTap: () {
                                                        data[index].delete();
                                                      },
                                                      value: 'Option 2',
                                                      child: Row(
                                                        children: [
                                                          Icon(Icons.cancel),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            child:
                                                                Text('Remove'),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                              child: Align(
                                                alignment: Alignment.topLeft,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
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
                      });
                }
              }),
        ));
  }
}
