import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'qr_code_state.dart';
part 'qr_code_cubit.freezed.dart';

class QrCodeCubit extends Cubit<QrCodeState> {
  QrCodeCubit() : super(const QrCodeState.initial());

  void toggleLogoQr(bool value) {
    if (value == state.isAddLogoQr) return;
    emit(state.copyWith(isAddLogoQr: value));
  }
}
