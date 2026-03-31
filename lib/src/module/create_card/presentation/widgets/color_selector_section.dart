import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import '../../../../../generated/assets.gen.dart';
import '../../../../../generated/colors.gen.dart';
import '../../../../common/extension/context_x.dart';
import '../../../../common/widgets/app_text.dart';
import '../../cubit/color_selector_cubit.dart';
import '../../cubit/color_selector_state.dart';

class ColorSelectorSection extends StatelessWidget {
  const ColorSelectorSection({super.key});

  void _showColorPicker(BuildContext context, Color currentColor) {
    Color selectedColor = currentColor;
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: AppText(context.s.card_style, textColor: ColorName.black),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: currentColor,
              onColorChanged: (color) {
                selectedColor = color;
              },
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: AppText(context.s.cancle, textColor: ColorName.black),
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
            ),
            TextButton(
              child: AppText(context.s.save, textColor: ColorName.black),
              onPressed: () {
                context.read<ColorSelectorCubit>().updateCustomColor(
                  selectedColor,
                );
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            context.s.card_style,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            textColor: ColorName.black07,
            padding: EdgeInsets.only(bottom: 16.h),
          ),
          SizedBox(
            height: 50.h,
            child: BlocBuilder<ColorSelectorCubit, ColorSelectorState>(
              builder: (context, state) {
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: state.colors.length + 1,
                  itemBuilder: (context, index) {
                    bool isSelected = index == state.selectedColorIndex;

                    //color picker
                    if (index == 0) {
                      return Padding(
                        padding: EdgeInsets.only(right: 8.w),
                        child: GestureDetector(
                          onTap: () =>
                              _showColorPicker(context, ColorName.primary),
                          child: Assets.icons.icColorPicker.svg(width: 40.w),
                        ),
                      );
                    }

                    int colorIndex = index - 1;

                    return GestureDetector(
                      onTap: () =>
                          context.read<ColorSelectorCubit>().selectColor(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsets.only(
                          right: colorIndex == state.colors.length - 1
                              ? 0
                              : 8.w,
                        ),
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? ColorName.black
                                : Colors.transparent,
                            width: 2.w,
                          ),
                        ),
                        child: CircleAvatar(
                          backgroundColor: state.colors[colorIndex],
                          radius: 18.w,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
