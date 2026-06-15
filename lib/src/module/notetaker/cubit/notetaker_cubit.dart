import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'notetaker_cubit.freezed.dart';
part 'notetaker_state.dart';

@injectable
class NotetakerCubit extends Cubit<NotetakerState> {
  NotetakerCubit() : super(const NotetakerState.initial()) {
    _startMockupAnimation();
  }

  bool _isAnimating = true;

  void toggleRecording() {
    emit(state.copyWith(isRecording: !state.isRecording));
  }

  Future<void> _startMockupAnimation() async {
    while (_isAnimating && !isClosed) {
      if (isClosed) return;
      emit(state.copyWith(mockupStep: 0));
      await Future.delayed(const Duration(milliseconds: 500));
      
      if (isClosed) return;
      emit(state.copyWith(mockupStep: 1));
      await Future.delayed(const Duration(milliseconds: 1500));
      
      if (isClosed) return;
      emit(state.copyWith(mockupStep: 2));
      await Future.delayed(const Duration(milliseconds: 1500));
      
      if (isClosed) return;
      emit(state.copyWith(mockupStep: 3));
      await Future.delayed(const Duration(milliseconds: 3000));
    }
  }

  @override
  Future<void> close() {
    _isAnimating = false;
    return super.close();
  }
}
