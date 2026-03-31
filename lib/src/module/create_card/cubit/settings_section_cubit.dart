import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_section_state.dart';
part 'settings_section_cubit.freezed.dart';

class SettingsSectionCubit extends Cubit<SettingsSectionState> {
  SettingsSectionCubit() : super(SettingsSectionState.initial());

  void toggleWhereWeMet(bool value) => emit(state.copyWith(isSelectedWhereWeMeet: value));
  void toggleRemoveBranding(bool value) => emit(state.copyWith(isSelectedRemoveBranding: value));

}
