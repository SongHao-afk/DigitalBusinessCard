import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../presentation/scan_mode.dart';

part 'scan_state.dart';
part 'scan_cubit.freezed.dart';

class ScanCubit extends Cubit<ScanState> {
  ScanCubit() : super(ScanState.initial(false, ScanMode.qrCode, false, null));

  void selectScanMode(ScanMode mode) {
    if (mode == state.scanMode) return;
    emit(state.copyWith(scanMode: mode));
  }

  void toggleFlash(bool value) {
    if(value == state.isFlashOn) return;
    emit(state.copyWith(isFlashOn: value));
  }

  void setCameraAccepted (bool value){
    if(value == state.isCameraAccepted) return;
    emit(state.copyWith(isCameraAccepted: value));
  }
}
