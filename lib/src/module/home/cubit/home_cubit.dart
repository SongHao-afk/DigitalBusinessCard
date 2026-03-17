import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'home_state.dart';
part 'home_cubit.freezed.dart';

@singleton
class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState.initial(0));

  void setTabIndex(int index) {
    if (state.currentIndex == index) return;
    emit(HomeState.initial(index));
  }
}
