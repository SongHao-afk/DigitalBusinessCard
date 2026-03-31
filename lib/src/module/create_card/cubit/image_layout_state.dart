part of 'image_layout_cubit.dart';

@freezed
abstract class ImageLayoutState with _$ImageLayoutState {
  const factory ImageLayoutState.initial({
    String? profileImagePath,
    String? companyLogoPath,
    String? coverPhotoPath,
  }) = _Initial;
}
