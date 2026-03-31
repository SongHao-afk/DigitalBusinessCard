import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import '../../../../generated/colors.gen.dart';
import 'color_selector_state.dart';

class ColorSelectorCubit extends Cubit<ColorSelectorState> {
  ColorSelectorCubit()
    : super(
        const ColorSelectorState.initial(
          colors: [
            ColorName.blue219,
            ColorName.black,
            ColorName.redF44,
            ColorName.orangeFF9,
            ColorName.yellowFFE,
            ColorName.brown795,
            ColorName.green4CA,
          ],
        ),
      );

  void selectColor(int index) {
    emit(state.copyWith(selectedColorIndex: index));
  }

  void updateCustomColor(Color color) {
    final newColors = List<Color>.from(state.colors)..insert(0, color);
    emit(state.copyWith(colors: newColors, selectedColorIndex: 1));
  }
}
