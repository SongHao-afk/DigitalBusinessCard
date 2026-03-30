import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../generated/colors.gen.dart';
import '../../../generated/assets.gen.dart';
import '../../common/extension/context_x.dart';
import '../../common/widgets/app_button.dart';
import '../../common/widgets/app_text.dart'; 

@RoutePage()
class ContactTab extends StatelessWidget {
  const ContactTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorName.white,
      appBar: AppBar(
        backgroundColor: ColorName.white,
        elevation: 0,
        scrolledUnderElevation: 0, 
        leading: IconButton(
          icon: Assets.icons.icMenu.svg(
            color: ColorName.black,
            width: 28.w,
            height: 28.h,
          ),
          onPressed: () {},
        ),
        title: AppText(
          context.s.contacts, 
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
          textColor: ColorName.black,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Assets.icons.icShare.svg(
              color: ColorName.black,
              width: 24.w,
              height: 24.h,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: Assets.icons.icAdd.svg(
              color: ColorName.black,
              width: 30.w,
              height: 30.h,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: Container(
              height: 44.h,
              decoration: BoxDecoration(
                color: ColorName.grayF9, 
                borderRadius: BorderRadius.circular(12.w),
                border: Border.all(
                  color: ColorName.grayBE, 
                  width: 1.w, 
                ),
              ),
              child: TextField(
                cursorColor: ColorName.black,
                style: TextStyle(color: ColorName.black, fontSize: 17.sp),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.transparent, 
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  
                  hintText: context.s.search,
                  hintStyle: TextStyle(color: ColorName.grayBE, fontSize: 17.sp),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(11.w),
                    child: Assets.icons.icSearch.svg(
                      color: ColorName.black,
                      width: 22.w,
                      height: 22.h,
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 11.h),
                ),
              ),
            )
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 130.w,
                    height: 130.h,
                    decoration: BoxDecoration(
                      color: ColorName.grayF9, 
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Assets.icons.icEmail.svg(
                        width: 65.w,
                        height: 65.h,
                        color: ColorName.primary.withOpacity(0.5),
                      ),
                    ),
                  ),
                  SizedBox(height: 32.h),
                  AppText(
                    context.s.no_contacts_yet,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    textColor: ColorName.black,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 12.h),
                  AppText(
                    context.s.share_back_description,
                    textAlign: TextAlign.center,
                    fontSize: 14.sp,
                    textColor: ColorName.grayBE,
                  ),
                  SizedBox(height: 40.h),
                  SizedBox(
                    width: 240.w,
                    height: 60.h,
                    child: AppButton(
                      onPressed: () {},
                      style: AppButtonStyle(
                        backgroundColor: ColorName.black,
                        borderColor: ColorName.grayBE,
                        borderWidth: 1.w, 
                        textColor: ColorName.white,
                      ),
                      title: context.s.share_my_card,
                      prefixIcon: Assets.icons.icShareCard.svg(
                        width: 26.w,
                        height: 26.h,
                        color: ColorName.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 60.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}