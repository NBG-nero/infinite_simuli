import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_overlay_app/core/constants/constants.dart';
import 'package:video_overlay_app/features/video_player/data/repositories/video_repository.dart';

import 'core/theme/app_theme.dart';
import 'features/video_player/presentation/bloc/video_bloc.dart';
import 'features/video_player/presentation/bloc/video_event.dart';
import 'features/video_player/presentation/pages/video_page.dart';

class VideoOverlayApp extends StatelessWidget {
  const VideoOverlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => VideoBloc(VideoRepository())..add(InitializeVideo()),
        ),
      ],

      child: MaterialApp(
        title: appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const VideoPage(),
      ),
    );
  }
}
