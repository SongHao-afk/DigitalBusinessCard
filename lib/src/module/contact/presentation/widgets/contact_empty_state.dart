import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:digital_business_card/generated/assets.gen.dart';
import 'package:digital_business_card/generated/colors.gen.dart';
import 'package:digital_business_card/src/common/extension/context_x.dart';
import 'package:digital_business_card/src/common/widgets/app_text.dart';

class ContactEmptyState extends StatelessWidget {
  const ContactEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 80.w,
          height: 80.h,
          decoration: BoxDecoration(
            color: ColorName.grayE5, // Or grayF9 based on exact design matching
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Center(
            child: Assets.icons.icShareCard.svg(
              width: 32.w,
              color: ColorName.black,
            ),
          ),
        ),
        SizedBox(height: 32.h),
        AppText(
          context.s.no_contacts_yet,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          textColor: ColorName.black,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 12.h),
        AppText(
          context.s.share_back_description,
          textAlign: TextAlign.center,
          fontSize: 14,
          textColor: ColorName.grayBE,
        ),
      ],
    );
  }
}
