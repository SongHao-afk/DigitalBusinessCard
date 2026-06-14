import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:digital_business_card/generated/assets.gen.dart';
import 'package:digital_business_card/generated/colors.gen.dart';
import 'package:digital_business_card/src/common/extension/context_x.dart';
import 'package:digital_business_card/src/common/widgets/app_button.dart';

class ShareCardButton extends StatelessWidget {
  const ShareCardButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240.w,
      height: 60.h,
      child: AppButton(
        onPressed: () {
          // TODO: Implement share logic
        },
        style: AppButtonStyle(
          backgroundColor: ColorName.black,
          borderColor: ColorName.grayBE,
          borderWidth: 1.w,
          textColor: ColorName.white,
          radius: 12.r, // Rounded corners to match the design
        ),
        title: context.s.share_my_card,
        prefixIcon: Assets.icons.icShareCard.svg(
          width: 26.w,
          color: ColorName.white,
        ),
      ),
    );
  }
}
