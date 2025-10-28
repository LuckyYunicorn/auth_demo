import 'package:auth_demo/auth/login/models/login_req_model.dart';
import 'package:equatable/equatable.dart';

sealed class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginButtonPressed extends LoginEvent {
  final LoginReqModel loginReqModel;
  LoginButtonPressed({required this.loginReqModel});

  @override
  List<Object?> get props => [loginReqModel];
}
