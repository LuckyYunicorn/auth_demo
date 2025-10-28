import 'package:auth_demo/auth/login/models/login_res_model.dart';
import 'package:equatable/equatable.dart';

sealed class LoginState extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoginInitialState extends LoginState {}

class LoginLoadingState extends LoginState {}

class LoginLoadedState extends LoginState {
  final LoginResModel? loginResModel;
  LoginLoadedState({this.loginResModel});

  @override
  List<Object?> get props => [loginResModel];
}

class LoginErrorState extends LoginState {
  final String? message;
  LoginErrorState({this.message});

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}
