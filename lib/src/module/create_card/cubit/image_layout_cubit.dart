import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

part 'image_layout_state.dart';
part 'image_layout_cubit.freezed.dart';

class ImageLayoutCubit extends Cubit<ImageLayoutState> {
  final ImagePicker _picker = ImagePicker();

  ImageLayoutCubit() : super(const ImageLayoutState.initial());

  Future<void> pickProfilePicture() async {
    final XFile? selectedImage = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1080,
      maxHeight: 1080,
    );

    if (selectedImage != null) {
      emit(state.copyWith(profileImagePath: selectedImage.path));
    }
  }

  Future<void> pickCompanyLogo() async {
    final XFile? selectedImage = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1080,
      maxHeight: 1080,
    );

    if (selectedImage != null) {
      emit(state.copyWith(companyLogoPath: selectedImage.path));
    }
  }

  Future<void> pickCoverPhoto() async {
    final XFile? selectedImage = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1080,
      maxHeight: 1080,
    );

    if (selectedImage != null) {
      emit(state.copyWith(coverPhotoPath: selectedImage.path));
    }
  }

  bool get hasPhoto =>
      state.profileImagePath != null ||
      state.companyLogoPath != null ||
      state.coverPhotoPath != null;

  void editCoverPhoto() {
    if (hasCoverPhoto) {
      pickCoverPhoto();
    } else if (hasCompanyPhoto) {
      pickCompanyLogo();
    } else if (hasProfilePhoto) {
      pickProfilePicture();
    }
  }

  bool get hasProfilePhoto => state.profileImagePath != null;

  bool get hasCompanyPhoto => state.companyLogoPath != null;

  bool get hasCoverPhoto => state.coverPhotoPath != null;

  bool get hasAllThreePhotos =>
      state.profileImagePath != null &&
      state.companyLogoPath != null &&
      state.coverPhotoPath != null;

  bool get hasAtLeastTwoPhotos =>
      [state.profileImagePath, state.companyLogoPath, state.coverPhotoPath]
          .where((path) => path != null)
          .length >= 2;

  String? getImagePathForCoverPhoto() =>
      state.coverPhotoPath ?? state.companyLogoPath ?? state.profileImagePath;
}
