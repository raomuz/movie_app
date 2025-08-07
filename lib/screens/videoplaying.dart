import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../Models/upcomingmodel.dart';

class VideoPlaying extends StatefulWidget {
  final String id;
  const VideoPlaying({required this.id, super.key});
  @override
  State<VideoPlaying> createState() => _VideoPlayingState();
}

class _VideoPlayingState extends State<VideoPlaying> {
  late YoutubePlayerController _controller;
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    MediaQueryData mediaQuery = MediaQuery.of(context);
    double screenWidth = mediaQuery.size.width;
    double screenHeight = mediaQuery.size.height;
    return MaterialApp(
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          body: Stack(
        children: [
          ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: 1,
              itemBuilder: (context, index) {
                YoutubePlayerController _controller = YoutubePlayerController(
                  initialVideoId: widget.id,
                  flags: YoutubePlayerFlags(),
                );

                return SizedBox(
                  height: screenHeight,
                  width: screenWidth,
                  child: Center(
                    child: YoutubePlayer(
                      controller: _controller,
                      progressIndicatorColor: Colors.amber,
                      onReady: () {},
                      bottomActions: [
                        ProgressBar(
                          isExpanded: true,
                          colors: ProgressBarColors(
                              playedColor: Colors.yellowAccent,
                              handleColor: Colors.yellowAccent),
                        )
                      ],
                    ),
                  ),
                );
              }),
          Padding(
              padding: const EdgeInsets.only(top: 30, left: 10),
              child: Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20)),
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.arrow_back_ios_rounded,
                  ),
                ),
              )),
        ],
      )),
    );
  }

  List<Results> videos = [];
  Future<List<Results>> getvideos() async {
    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/movie/${widget.id}/videos?api_key=68f61d3009b34b74785c35926627fa00'),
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
}
