import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../extension/context_x.dart';

import '../../../generated/colors.gen.dart';
import '../extension/string_x.dart';
import 'app_text.dart';

class AppCupertinoDialog extends StatelessWidget {
  final String title;
  final String? content;
  final Color? titleColor;
  final String? submitButtonTitle;
  final VoidCallback? onSubmit;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;
  const AppCupertinoDialog({
    super.key,
    required this.title,
    this.content,
    this.titleColor,
    this.onSubmit,
    this.submitButtonTitle,
    this.onCancel,
    this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: AppText(
        title,
        textCase: TextCaseType.capitalized,
        textColor: titleColor ?? ColorName.black07,
        fontSize: 18,
        fontWeight: FontWeight.w800,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      ),
      content: AppText(
        content,
        textColor: ColorName.black,
        fontWeight: FontWeight.w400,
        textAlign: TextAlign.left,
      ),
      actions: [
        CupertinoDialogAction(
          onPressed: () {
            onCancel?.call();
            Navigator.of(context).pop();
          },
          child: AppText(context.s.cancle, textColor: ColorName.primary),
        ),
        CupertinoDialogAction(
          onPressed: () {
            onConfirm?.call();
            Navigator.of(context).pop();
          },
          child: AppText(
            submitButtonTitle ?? context.s.confirm,
            textColor: titleColor ?? ColorName.primary,
          ),
        ),
      ],
    );
  }
}
