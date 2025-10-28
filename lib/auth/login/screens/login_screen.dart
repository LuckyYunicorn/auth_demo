import 'package:auth_demo/auth/login/bloc/login_bloc.dart';
import 'package:auth_demo/auth/login/bloc/login_event.dart';
import 'package:auth_demo/auth/login/bloc/login_state.dart';
import 'package:auth_demo/auth/login/models/login_req_model.dart';
import 'package:auth_demo/auth/signup/screens/signup.dart';
import 'package:auth_demo/home/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(title: Text("Login")),
        body: Center(
          child: BlocListener<LoginBloc,LoginState>(
            listener: (context, state) {
              if (state is LoginErrorState) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message ?? "")));
              }
              if (state is LoginLoadedState) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Login Successfully!")));
              }

              if (state is LoginLoadedState) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              }
            },
            child: BlocBuilder<LoginBloc, LoginState>(
              builder: (context, state) {
                return Column(
                        spacing: 20,
                        children: [
                          Icon(Icons.lock_outline, size: 50),
                          _textField(
                            controller: _usernameController,
                            labelText: "Username",
                          ),
                          _textField(
                            controller: _passwordController,
                            labelText: "Password",
                          ),
                          SizedBox(
                            width: 200,
                            child: ElevatedButton(
                              onPressed: () {
                                context.read<LoginBloc>().add(
                                  LoginButtonPressed(
                                    loginReqModel: LoginReqModel(
                                      username: _usernameController.text,
                                      password: _passwordController.text,
                                    ),
                                  ),
                                );
                              },
                              child:state is LoginLoadingState
                                  ? Center(child: CircularProgressIndicator())
                                  :  Text("Login"),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Don't have an account "),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SignupScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Signup",
                                  style: TextStyle(
                                    color: Colors.amber,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
              },
            ),
          ),
        ),

    );
  }
}

Widget _textField({
  required TextEditingController controller,
  required String labelText,
}) {
  return TextField(
    controller: controller,
    decoration: InputDecoration(labelText: labelText),
  );
}
