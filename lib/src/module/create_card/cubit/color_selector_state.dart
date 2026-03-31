import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'color_selector_state.freezed.dart';

@freezed
abstract class ColorSelectorState with _$ColorSelectorState {
  const factory ColorSelectorState.initial({
    @Default(1) int selectedColorIndex,
    @Default([]) List<Color> colors,
  }) = _Initial;
}
