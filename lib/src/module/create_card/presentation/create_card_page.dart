import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // Thêm import này
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../generated/colors.gen.dart';
import '../../../common/extension/context_x.dart';
import '../../../common/widgets/app_button.dart';
import '../../../common/widgets/app_text.dart';
import '../cubit/create_card_cubit.dart'; // Thêm import này
import 'widgets/color_selector_section.dart';
import 'widgets/image_layout_section.dart';
import 'widgets/personal_details_section.dart';
import 'widgets/qr_code_section.dart';
import 'widgets/settings_section.dart';
import 'widgets/social_links_grid.dart';

@RoutePage()
class CreateCardPage extends StatelessWidget {
  const CreateCardPage({super.key});

  Widget _buildSectionDivider() {
    return Container(
      height: 12.h,
      width: double.infinity,
      color: ColorName.grayF9,
    );
  }

  @override
  Widget build(BuildContext context) {
    // BƯỚC SỬA LỖI: Bọc toàn bộ Scaffold bằng BlocProvider
    return BlocProvider(
      create: (context) => CreateCardCubit(),
      child: Scaffold(
        backgroundColor: ColorName.white,
        appBar: AppBar(
          backgroundColor: ColorName.white,
          elevation: 0,
          centerTitle: true,
          leadingWidth: 80.w,
          leading: TextButton(
            onPressed: () => context.router.maybePop(),
            child: AppText(
              context.s.cancle,
              maxLines: 1,
              textColor: ColorName.black,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(
                'Blinq',
                textColor: ColorName.black,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
              ),
              SizedBox(width: 4.w),
              Icon(Icons.edit, size: 16.sp, color: ColorName.black),
            ],
          ),
          actions: [
            // Sử dụng Builder hoặc BlocBuilder để lấy đúng context chứa Provider
            BlocBuilder<CreateCardCubit, CreateCardState>(
              builder: (context, state) {
                return TextButton(
                  onPressed: () => context.read<CreateCardCubit>().saveCard(),
                  child: AppText(
                    context.s.save,
                    textColor: ColorName.grayBE,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(20.w),
                      child: const ColorSelectorSection(),
                    ),
                    _buildSectionDivider(),
                    Padding(
                      padding: EdgeInsets.all(20.w),
                      child: const ImageLayoutSection(),
                    ),
                    _buildSectionDivider(),
                    Padding(
                      padding: EdgeInsets.all(20.w),
                      child: const PersonalDetailsSection(),
                    ),
                    _buildSectionDivider(),
                    const SocialLinksGrid(),
                    _buildSectionDivider(),
                    Padding(
                      padding: EdgeInsets.all(20.w),
                      child: const QrCodeSection(),
                    ),
                    _buildSectionDivider(),
                    Padding(
                      padding: EdgeInsets.all(20.w),
                      child: const SettingsSection(),
                    ),
                    _buildSectionDivider(),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: Center(
                        child: TextButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.delete,
                              color: ColorName.redDelete, size: 20.sp),
                          label: AppText(
                            context.s.delete_card,
                            textColor: ColorName.redDelete,
                            fontWeight: FontWeight.bold,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 30.h),
              decoration: BoxDecoration(
                color: ColorName.white,
                boxShadow: [
                  BoxShadow(
                    color: ColorName.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: AppButton(
                onPressed: () {},
                title: context.s.preview_card,
              ),
            ),
          ],
        ),
      ),
    );
  }
}