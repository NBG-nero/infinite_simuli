import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';
import '../../data/repositories/video_repository.dart';
import 'video_event.dart';
import 'video_state.dart';

class VideoBloc extends Bloc<VideoEvent, VideoState> {
  final VideoRepository repository;
  VideoPlayerController? controller;

  VideoBloc(this.repository) : super(VideoLoading()) {
    on<InitializeVideo>(_onInitializeVideo);
    on<PlayVideo>(_onPlayVideo);
    on<PauseVideo>(_onPauseVideo);
  }

  Future<void> _onInitializeVideo(
    InitializeVideo event,
    Emitter<VideoState> emit,
  ) async {
    try {
      controller = await repository.initializeVideo();
      emit(VideoLoaded(controller!));
    } catch (e) {
      emit(VideoError(e.toString()));
      debugPrint(e.toString());
    }
  }

  void _onPlayVideo(PlayVideo event, Emitter<VideoState> emit) {
    controller?.play();
  }

  void _onPauseVideo(PauseVideo event, Emitter<VideoState> emit) {
    controller?.pause();
  }

  @override
  Future<void> close() {
    controller?.dispose();
    return super.close();
  }
}
