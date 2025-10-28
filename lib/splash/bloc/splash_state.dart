import 'package:equatable/equatable.dart';

// Base state (sealed for safety)
sealed class SplashState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SplashLoadingState extends SplashState {}

class SplashLoadedState extends SplashState {}
