part of 'scan_cubit.dart';

@freezed
abstract class ScanState with _$ScanState {
  const factory ScanState.initial(
    bool isCameraAccepted,
    ScanMode scanMode,
    bool isFlashOn,
    String? resultPath,
  ) = _Initial;
}
