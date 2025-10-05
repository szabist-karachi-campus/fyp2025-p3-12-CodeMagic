import 'package:flutter/material.dart';

import 'package:video_player/video_player.dart';
/////////THISS PROJECT IS THE RESULT OF MY NON STOP EFFORTS AND HARD WORK OF ALMOST A YEAR 
///tHIS IS AHMED IBRAHIM ///////////AND THIS IS MY EMAIL FOR ANY JOB OPPORTUNITES//
///ahmedibrahim.skj@gmail.com


// class SamplePlayer extends StatefulWidget {
//   const SamplePlayer({super.key, required this.video});

//   final String video;

//   @override
//   // ignore: library_private_types_in_public_api
//   _SamplePlayerState createState() => _SamplePlayerState();
// }

// class _SamplePlayerState extends State<SamplePlayer> {
//   late FlickManager flickManager;

//   @override
//   void initState() {
//     super.initState();
//     flickManager = FlickManager(
//         videoPlayerController: VideoPlayerController.network(widget.video));
//   }

//   @override
//   void dispose() {
//     flickManager.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: FlickVideoPlayer(flickManager: flickManager),
//     );
//   }
// }







class VideoDemo extends StatefulWidget {
  const VideoDemo({super.key, required this.video});
  final String video;
  @override
  VideoDemoState createState() => VideoDemoState();
}

class VideoDemoState extends State<VideoDemo> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    _controller = VideoPlayerController.asset(widget.video);
    _initializeVideoPlayerFuture = _controller.initialize();
    _controller.setLooping(true);
    _controller.setVolume(1.0);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Column(
      children: [
        FutureBuilder(
            future: _initializeVideoPlayerFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                );
              } else {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
            }),
        FloatingActionButton(
          onPressed: () {
            setState(() {
              if (_controller.value.isPlaying) {
                _controller.pause();
              } else {
                _controller.play();
              }
            });
          },
          child: Icon(
              _controller.value.isPlaying ? Icons.pause : Icons.play_arrow),
        )
      ],
    );
  }
}
