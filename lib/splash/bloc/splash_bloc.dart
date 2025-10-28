import 'package:auth_demo/splash/bloc/splash_event.dart';
import 'package:auth_demo/splash/bloc/splash_state.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashLoadedState()) {
    on<SplashStart>(_splashStart);
  }
  Future<void> _splashStart(
    SplashStart event,
    Emitter<SplashState> emit,
  ) async {
    emit(SplashLoadingState());
    await Future.delayed(Duration(seconds: 3));
    emit(SplashLoadedState());
  }
}
