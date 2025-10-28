import 'package:auth_demo/home/bloc/image_picker_event.dart';
import 'package:auth_demo/home/bloc/image_picker_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerBloc extends Bloc<ImagePickerEvent, ImagePickerState> {
  final ImagePicker _picker = ImagePicker();

  ImagePickerBloc() : super(ImagePickerInitial()) {
    on<PickImageFromGallery>(_onPickImageFromGallery);
    on<PickImageFromCamera>(_onPickImageFromCamera);
  }

  Future<void> _onPickImageFromGallery(
    PickImageFromGallery event,
    Emitter<ImagePickerState> emit,
  ) async {
    try {
      final XFile? file = await _picker.pickImage(source: ImageSource.gallery);

      if (file != null) {
        emit(ImagePickerDone(file: file));
      } else {
        emit(ImagePickerError(message: "No image selected"));
      }
    } catch (e) {
      emit(ImagePickerError(message: e.toString()));
    }
  }

  Future<void> _onPickImageFromCamera(
    PickImageFromCamera event,
    Emitter<ImagePickerState> emit,
  ) async {
    try {
      final XFile? file = await _picker.pickImage(source: ImageSource.camera);

      if (file != null) {
        emit(ImagePickerDone(file: file));
      } else {
        emit(ImagePickerError(message: "No image selected"));
      }
    } catch (e) {
      emit(ImagePickerError(message: e.toString()));
    }
  }
}
