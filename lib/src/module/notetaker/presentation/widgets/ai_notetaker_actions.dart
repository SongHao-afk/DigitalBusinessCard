import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:digital_business_card/generated/colors.gen.dart';
import 'package:digital_business_card/src/common/extension/context_x.dart';
import 'package:digital_business_card/src/common/widgets/app_button.dart';
import 'package:digital_business_card/src/common/widgets/app_text.dart';

class AiNotetakerActions extends StatelessWidget {
  const AiNotetakerActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorName.white,
      padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppText(
            context.s.take_ai_notes,
            fontSize: 28, // Made larger as per design
            fontWeight: FontWeight.bold,
            textColor: ColorName.black,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AppText(
              context.s.capture_insights,
              fontSize: 16,
              textColor: ColorName.grayBE,
              textAlign: TextAlign.center,
              height: 1.4,
            ),
          ),
          SizedBox(height: 40.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: ColorName.grayF9, // filled light gray instead of bordered
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: AppText(
                    context.s.always_get_consent,
                    fontSize: 12,
                    textColor: ColorName.black33,
                  ),
                ),
                SizedBox(width: 8.w),
                Icon(
                  Icons.open_in_new,
                  size: 14.sp,
                  color: ColorName.black33,
                ),
              ],
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: 60.h,
            child: AppButton(
              onPressed: () {
                // TODO: Handle take note action
              },
              style: AppButtonStyle(
                backgroundColor: ColorName.black,
                textColor: ColorName.white,
                radius: 30.r,
              ),
              title: context.s.take_note,
              prefixIcon: Icon(
                Icons.mic,
                color: ColorName.white,
                size: 24.sp,
              ),
              spacing: 12.w,
            ),
          ),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }
}
