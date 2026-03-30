part of 'create_card_cubit.dart';

@freezed
abstract class CreateCardState with _$CreateCardState {
  const factory CreateCardState.initial({
    @Default(0) int selectedColorIndex,
    String? profileImagePath,
    String? companyLogoPath,
    String? coverPhotoPath,
    @Default('') String fullName,
    @Default('') String jobTitle,
    @Default('') String department,
    @Default('') String company,
    @Default('') String headline,
    @Default('') String accreditations,
    @Default(false) bool isAddLogoQr,
    @Default(false) bool isAddWhereWeMet,
    @Default(false) bool isRemoveBranding,
  }) = _Initial;
}