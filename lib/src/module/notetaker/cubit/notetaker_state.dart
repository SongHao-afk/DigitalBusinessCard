part of 'notetaker_cubit.dart';

@freezed
abstract class NotetakerState with _$NotetakerState {
  const factory NotetakerState.initial({
    @Default(false) bool isRecording,
    @Default(0) int mockupStep,
  }) = _Initial;
}
