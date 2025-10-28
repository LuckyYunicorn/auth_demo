import 'dart:convert';

import 'package:auth_demo/auth/login/bloc/login_event.dart';
import 'package:auth_demo/auth/login/bloc/login_state.dart';
import 'package:auth_demo/auth/login/models/login_req_model.dart';
import 'package:auth_demo/auth/login/models/login_res_model.dart';
import 'package:auth_demo/auth/login/repository/login_repository.dart';
import 'package:auth_demo/user/user_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitialState()) {
    on<LoginButtonPressed>(_loginButtonPressed);
  }

  void _loginButtonPressed(
    LoginButtonPressed event,
    Emitter<LoginState> state,
  ) async {
    emit(LoginLoadingState());

    LoginRepository loginRepository = LoginRepository();
    http.Response response = await loginRepository.login(
      loginReqModel: event.loginReqModel,
    );

    var res = jsonDecode(response.body);

    if (response.statusCode == 200) {
      UserModel userModel = UserModel.instance;
      userModel.fromJson(res);

      emit(LoginLoadedState(loginResModel: LoginResModel.fromJson(res)));
    } else {
      emit(LoginErrorState(message: res['message']));
    }
  }
}
