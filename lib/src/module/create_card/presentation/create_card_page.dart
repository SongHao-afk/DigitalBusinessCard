import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../generated/assets.gen.dart';
import '../../../../generated/colors.gen.dart';
import '../../../common/constants/ui_const.dart';
import '../../../common/extension/context_x.dart';
import '../../../common/utils/getit_utils.dart';
import '../../../common/widgets/app_button.dart';
import '../../../common/widgets/app_text.dart';
import '../cubit/color_selector_cubit.dart';
import '../cubit/create_card_cubit.dart';
import '../cubit/image_layout_cubit.dart';
import '../cubit/personal_details_cubit.dart';
import '../cubit/qr_code_cubit.dart';
import '../cubit/settings_section_cubit.dart';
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
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<CreateCardCubit>()),
        BlocProvider(create: (context) => ImageLayoutCubit()),
        BlocProvider(create: (context) => ColorSelectorCubit()),
        BlocProvider(create: (context) => PersonalDetailsCubit()),
        BlocProvider(create: (context) => QrCodeCubit()),
        BlocProvider(create: (context) => SettingsSectionCubit()),
      ],
      child: Scaffold(
        backgroundColor: ColorName.white,
        appBar: AppBar(
          backgroundColor: ColorName.white,
          toolbarHeight: UIConst.toolbarHeight.h,
          elevation: 0,
          centerTitle: true,
          leadingWidth: 80.w,
          leading: TextButton(
            onPressed: () => context.router.maybePop(),
            child: AppText(
              context.s.cancle,
              maxLines: 1,
              textColor: ColorName.black,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(
                UIConst.appShortName,
                textColor: ColorName.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                padding: EdgeInsets.only(right: 4.w),
              ),
              Assets.icons.icEdit.svg(width: 16.w, color: ColorName.black),
            ],
          ),
          actions: [
            BlocBuilder<CreateCardCubit, CreateCardState>(
              builder: (context, state) {
                return TextButton(
                  onPressed: () => context.read<CreateCardCubit>().saveCard(),
                  child: AppText(
                    context.s.save,
                    textColor: ColorName.grayBE,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    padding: EdgeInsets.only(right: 12.w),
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
                    const ColorSelectorSection(),
                    _buildSectionDivider(),
                    const ImageLayoutSection(),
                    _buildSectionDivider(),
                    const PersonalDetailsSection(),
                    _buildSectionDivider(),
                    const SocialLinksGrid(),
                    _buildSectionDivider(),
                    const QrCodeSection(),
                    _buildSectionDivider(),
                    const SettingsSection(),
                    _buildSectionDivider(),
                    Container(
                      padding: EdgeInsets.only(bottom: 20.h),
                      color: ColorName.grayF9,
                      child: Center(
                        child: TextButton.icon(
                          onPressed: () {},
                          icon: Assets.icons.icTrash.svg(
                            color: ColorName.redF44,
                            width: 20.sp,
                          ),
                          label: AppText(
                            context.s.delete_card,
                            textColor: ColorName.redF44,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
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
                    color: ColorName.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: AppButton(
                onPressed: () {
                  //TODO: preview card
                },
                title: context.s.preview_card,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
