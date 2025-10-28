import 'dart:io';

import 'package:auth_demo/auth/login/models/login_req_model.dart';
import 'package:auth_demo/home/bloc/image_picker_bloc.dart';
import 'package:auth_demo/home/bloc/image_picker_event.dart';
import 'package:auth_demo/user/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../auth/login/bloc/login_bloc.dart';
import '../../auth/login/bloc/login_state.dart';
import '../bloc/image_picker_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UserModel user = UserModel.instance;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ImagePickerBloc(),
      child: BlocListener<ImagePickerBloc, ImagePickerState>(
        listener: (context, state) {
          if (state is ImagePickerError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Scaffold(
          appBar: AppBar(title: Text("Home")),
          body: BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    BlocBuilder<ImagePickerBloc, ImagePickerState>(
                      builder: (context, state) {
                        return InkWell(
                          onTap: () {
                            context.read<ImagePickerBloc>().add(
                              PickImageFromGallery(),
                            );
                          },

                          child: (state is ImagePickerDone)
                              ? CircleAvatar(
                                  radius: 80,
                                  backgroundImage: FileImage(
                                    File(state.file.path),
                                  ),
                                )
                              : CircleAvatar(radius: 80),
                        );
                      },
                    ),
                    Text("${user.id}"),
                    Text("${user.firstName}"),
                    Text("${user.lastName}"),
                    Text("${user.email}"),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
