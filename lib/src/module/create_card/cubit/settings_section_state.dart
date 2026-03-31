part of 'settings_section_cubit.dart';

@freezed
abstract class SettingsSectionState with _$SettingsSectionState {
  const factory SettingsSectionState.initial({
    @Default(false) bool isSelectedWhereWeMeet,
    @Default(false) bool isSelectedRemoveBranding,
  }) = _Initial;
}
