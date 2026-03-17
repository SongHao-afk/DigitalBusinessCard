import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../generated/colors.gen.dart';
import '../extension/context_x.dart';
import 'app_button.dart';
import 'app_text.dart';

enum AppDialogType { warning, success }

class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.title,
    this.child,
    this.dialogRadius = 12,
    this.insetPadding,
    this.contentPadding,
    this.type,
    this.icon,
    this.titleButton,
    this.onTap,
    this.titleFontWeight,
  });
  final Widget? child;
  final EdgeInsets? insetPadding;
  final double dialogRadius;
  final String title;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? contentPadding;
  final AppDialogType? type;
  final Widget? icon;
  final String? titleButton;
  final FontWeight? titleFontWeight;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding:
          insetPadding ??
          EdgeInsets.only(
            left: 16.w,
            right: 16.w,
            bottom: context.mediaQuery.size.height / 2 - 350.h,
          ),
      elevation: 0,
      backgroundColor: ColorName.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(dialogRadius.sp),
      ),
      child: Padding(
        padding: contentPadding ?? EdgeInsets.zero,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12.h),
            icon ??
                (type == AppDialogType.warning
                    ? const Icon(Icons.warning)
                    : type == AppDialogType.success
                    ? const Icon(Icons.check)
                    : SizedBox.shrink()),
            AppText(
              title,
              fontSize: 18,
              fontWeight: titleFontWeight ?? FontWeight.w800,
              textColor: ColorName.black,
              padding: EdgeInsets.only(top: 9.h, bottom: 16.h),
            ),
            child ?? SizedBox.shrink(),
            SizedBox(height: 24),
            AppButton(
              onPressed: () {
                if (onTap != null) {
                  onTap!.call();
                } else {
                  Navigator.of(context).pop();
                }
              },
              title: titleButton ?? 'Ok',
              margin: EdgeInsets.only(bottom: 12.h, left: 24.h, right: 24.h),
            ),
          ],
        ),
      ),
    );
  }
}
