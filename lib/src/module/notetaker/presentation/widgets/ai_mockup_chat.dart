import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:digital_business_card/generated/assets.gen.dart';
import 'package:digital_business_card/generated/colors.gen.dart';
import 'package:digital_business_card/src/common/extension/context_x.dart';
import 'package:digital_business_card/src/common/widgets/app_text.dart';

import 'package:digital_business_card/src/module/notetaker/cubit/notetaker_cubit.dart';

class AiMockupChat extends StatelessWidget {
  const AiMockupChat({super.key});

  Widget _buildAnimatedItem({
    required int currentStep,
    required int targetStep,
    required Widget child,
  }) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 500),
      opacity: currentStep >= targetStep ? 1.0 : 0.0,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
        offset: currentStep >= targetStep ? Offset.zero : const Offset(0, 0.2),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotetakerCubit, NotetakerState>(
      builder: (context, state) {
        final currentStep = state.mockupStep;

        return Container(
          color: ColorName.primary,
          width: double.infinity,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.only(left: 48.w, right: 48.w, top: 40.h),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Shadow background card
                  Positioned(
                    top: 20.h,
                    bottom: 0,
                    right: -20.w,
                    width: 60.w,
                    child: Container(
                      decoration: BoxDecoration(
                        color: ColorName.black.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
                      ),
                    ),
                  ),
                  // Main white card
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: ColorName.whiteFE,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 24.h),
                        // Pill row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                              decoration: BoxDecoration(
                                border: Border.all(color: ColorName.grayBE, width: 0.5.w),
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.pause, size: 14.sp, color: ColorName.black),
                                  SizedBox(width: 4.w),
                                  AppText(context.s.pause, fontSize: 13, textColor: ColorName.black),
                                ],
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Row(
                              children: List.generate(3, (index) {
                                return _buildAnimatedItem(
                                  currentStep: currentStep,
                                  targetStep: 1,
                                  child: Container(
                                    margin: EdgeInsets.symmetric(horizontal: 2.w),
                                    width: 6.w, height: 6.w,
                                    decoration: const BoxDecoration(
                                      color: ColorName.primary, 
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                );
                              }),
                            ),
                            SizedBox(width: 12.w),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                              decoration: BoxDecoration(
                                color: ColorName.black,
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.stop, size: 14.sp, color: ColorName.white),
                                  SizedBox(width: 4.w),
                                  AppText(context.s.end, fontSize: 13, textColor: ColorName.white),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 40.h),
                        
                        // Chat messages
                        _buildAnimatedItem(
                          currentStep: currentStep,
                          targetStep: 1,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.w),
                            child: AppText(
                              context.s.mock_chat_msg_1,
                              fontSize: 16,
                              textAlign: TextAlign.left,
                              textColor: ColorName.black,
                              fontWeight: FontWeight.w400,
                              height: 1.4,
                            ),
                          ),
                        ),
                        SizedBox(height: 24.h),
                        _buildAnimatedItem(
                          currentStep: currentStep,
                          targetStep: 2,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.w),
                            child: AppText(
                              context.s.mock_chat_msg_2,
                              fontSize: 16,
                              textAlign: TextAlign.left,
                              textColor: ColorName.black,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                        ),
                        SizedBox(height: 24.h),
                        _buildAnimatedItem(
                          currentStep: currentStep,
                          targetStep: 3,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.w),
                            child: AppText(
                              context.s.mock_chat_msg_3,
                              fontSize: 16,
                              textAlign: TextAlign.left,
                              textColor: ColorName.black,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Simulated Left Avatar (Person A) for Text 2
                  Positioned(
                    left: -35.w,
                    top: 164.h,
                    child: _buildAnimatedItem(
                      currentStep: currentStep,
                      targetStep: 2,
                      child: SizedBox(
                        width: 52.w,
                        height: 40.w,
                        child: Stack(
                          alignment: Alignment.centerLeft,
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              right: -8.w,
                              child: Icon(Icons.arrow_right, color: ColorName.black, size: 24.sp),
                            ),
                            CircleAvatar(
                              radius: 20.r,
                              backgroundColor: ColorName.transparent,
                              backgroundImage: Assets.images.imgAvatarWoman.provider(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Simulated Right Avatar (Person B) moving from Text 1 to Text 3
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeInOutCubic,
                    right: -20.w,
                    top: currentStep < 3 ? 96.h : 222.h, // Adjusted to 222.h to center vertically with the 1-line text
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 500),
                      opacity: currentStep >= 1 ? 1.0 : 0.0,
                      child: SizedBox(
                        width: 52.w,
                        height: 40.w,
                        child: Stack(
                          alignment: Alignment.centerRight,
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              left: -8.w,
                              child: Icon(Icons.arrow_left, color: ColorName.black, size: 24.sp),
                            ),
                            CircleAvatar(
                              radius: 20.r,
                              backgroundColor: ColorName.transparent,
                              backgroundImage: Assets.images.imgAvatarMan.provider(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
