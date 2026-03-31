part of 'qr_code_cubit.dart';

@freezed
abstract class QrCodeState with _$QrCodeState {
  const factory QrCodeState.initial({@Default(false) bool isAddLogoQr}) =
      _Initial;
}
