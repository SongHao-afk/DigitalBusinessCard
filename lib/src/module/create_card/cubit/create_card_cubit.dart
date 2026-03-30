import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_card_cubit.freezed.dart'; 

part 'create_card_state.dart';

class CreateCardCubit extends Cubit<CreateCardState> {
  CreateCardCubit() : super(const CreateCardState.initial());

  // Section: Color Selector
  void selectColor(int index) {
    emit(state.copyWith(selectedColorIndex: index));
  }

  // Section: Image Layout
  void updateProfileImage(String? path) => emit(state.copyWith(profileImagePath: path));
  void updateCompanyLogo(String? path) => emit(state.copyWith(companyLogoPath: path));
  void updateCoverPhoto(String? path) => emit(state.copyWith(coverPhotoPath: path));

  // Section: Personal Details
  void updateFullName(String value) => emit(state.copyWith(fullName: value));
  void updateJobTitle(String value) => emit(state.copyWith(jobTitle: value));
  void updateDepartment(String value) => emit(state.copyWith(department: value));
  void updateCompany(String value) => emit(state.copyWith(company: value));
  void updateHeadline(String value) => emit(state.copyWith(headline: value));
  void updateAccreditations(String value) => emit(state.copyWith(accreditations: value));

  // Section: Settings & QR
  void toggleLogoQr(bool value) => emit(state.copyWith(isAddLogoQr: value));
  void toggleWhereWeMet(bool value) => emit(state.copyWith(isAddWhereWeMet: value));
  void toggleRemoveBranding(bool value) => emit(state.copyWith(isRemoveBranding: value));

  void saveCard() {
    // Logic lưu
  }
}