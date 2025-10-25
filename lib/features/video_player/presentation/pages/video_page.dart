import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/formats.dart';
import '../../../../core/widgets/overlay_text_editor.dart';
import '../bloc/video_bloc.dart';
import '../bloc/video_state.dart';

class VideoPage extends StatefulWidget {
  const VideoPage({super.key});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  String _overlayText = "Welcome to Infinitesimuli";
  double _fontSize = 32;
  Color _color = AppColors.textPrimary;
  String _fontFamily = 'Roboto';
  bool _showEditor = false;
  bool _isPlaying = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<VideoBloc, VideoState>(
          builder: (context, state) {
            if (state is VideoLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is VideoLoaded) {
              final controller = state.controller;
              return Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: controller.value.size.width,
                        height: controller.value.size.height,
                        child: VideoPlayer(controller),
                      ),
                    ),
                  ),

                  Positioned.fill(
                    child: Center(
                      child: Text(
                        _overlayText,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.overlayText.copyWith(
                          fontSize: _fontSize,
                          color: _color,
                          fontFamily: _fontFamily,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 100,
                    left: 20,
                    right: 20,
                    child: Column(
                      children: [
                        VideoProgressIndicator(
                          controller,
                          allowScrubbing: true,
                          colors: const VideoProgressColors(
                            playedColor: Colors.white,
                            bufferedColor: Colors.white38,
                            backgroundColor: Colors.black26,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              formatDuration(controller.value.position),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              formatDuration(controller.value.duration),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              iconSize: 40,
                              color: Colors.white70,
                              onPressed: () {
                                final current = controller.value.position;
                                final target =
                                    current - const Duration(seconds: 10);
                                controller.seekTo(
                                  target < Duration.zero
                                      ? Duration.zero
                                      : target,
                                );
                              },
                              icon: const Icon(Icons.replay_10),
                            ),

                            IconButton(
                              iconSize: 48,
                              color: Colors.white,
                              onPressed: () {
                                setState(() {
                                  if (controller.value.isPlaying) {
                                    controller.pause();
                                    _isPlaying = false;
                                  } else {
                                    controller.play();
                                    _isPlaying = true;
                                  }
                                });
                              },
                              icon: Icon(
                                _isPlaying
                                    ? Icons.pause_circle
                                    : Icons.play_circle,
                              ),
                            ),

                            IconButton(
                              iconSize: 40,
                              color: Colors.white70,
                              onPressed: () {
                                final current = controller.value.position;
                                final max = controller.value.duration;
                                final target =
                                    current + const Duration(seconds: 10);
                                controller.seekTo(target > max ? max : target);
                              },
                              icon: const Icon(Icons.forward_10),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  if (_showEditor)
                    Positioned(
                      bottom: 40,
                      left: 20,
                      right: 20,
                      child: OverlayTextEditor(
                        initialText: _overlayText,
                        onChanged: (text, size, color, fontFamily) {
                          setState(() {
                            _overlayText = text;
                            _fontSize = size;
                            _color = color;
                            _fontFamily = fontFamily;
                          });
                        },
                      ),
                    ),
                  Positioned(
                    top: 20,
                    right: 20,
                    child: FloatingActionButton(
                      backgroundColor: AppColors.secondary,
                      onPressed: () {
                        setState(() => _showEditor = !_showEditor);
                      },
                      child: Icon(
                        _showEditor ? Icons.close : Icons.edit,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              );
            } else if (state is VideoError) {
              return Center(child: Text("Error: ${state.message}"));
            } else {
              return const Center(child: Text("Initializing video..."));
            }
          },
        ),
      ),
    );
  }
}
