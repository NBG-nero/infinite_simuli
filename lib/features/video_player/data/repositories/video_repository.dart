import 'dart:io';
import 'package:video_overlay_app/core/constants/constants.dart';
import 'package:video_player/video_player.dart';

class VideoRepository {
  Future<VideoPlayerController> initializeVideo() async {
    late VideoPlayerController controller;

    if (Platform.isAndroid) {
      controller = VideoPlayerController.asset(androidPath);
    } else {
      controller = VideoPlayerController.networkUrl(Uri.parse(iosUri));
    }

    await controller.initialize();
    await controller.setLooping(true);
    await controller.play();
    return controller;
  }
}
