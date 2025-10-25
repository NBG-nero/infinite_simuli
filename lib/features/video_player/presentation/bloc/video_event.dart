import 'package:equatable/equatable.dart';

abstract class VideoEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class InitializeVideo extends VideoEvent {}
class PlayVideo extends VideoEvent {}
class PauseVideo extends VideoEvent {}
