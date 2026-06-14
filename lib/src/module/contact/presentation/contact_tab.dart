import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:digital_business_card/generated/assets.gen.dart';
import 'package:digital_business_card/generated/colors.gen.dart';
import 'package:digital_business_card/src/common/constants/ui_const.dart';
import 'package:digital_business_card/src/common/extension/context_x.dart';
import 'package:digital_business_card/src/common/utils/getit_utils.dart';
import 'package:digital_business_card/src/common/widgets/app_text.dart';
import '../cubit/contact_cubit.dart';
import 'widgets/contact_empty_state.dart';
import 'widgets/share_card_button.dart';

class ContactTab extends StatelessWidget {
  const ContactTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ContactCubit>(),
      child: const _ContactTabView(),
    );
  }
}

class _ContactTabView extends StatelessWidget {
  const _ContactTabView();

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
          ),
          onPressed: () {
            //TODO: Open drawer
          },
        ),
        title: AppText(
          context.s.contacts,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          textColor: ColorName.black,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Assets.icons.icShare.svg(
              color: ColorName.black,
              width: UIConst.iconSize.w,
            ),
            onPressed: () {
              //TODO: Share contact information
            },
          ),
          IconButton(
            icon: Assets.icons.icAdd.svg(
              color: ColorName.black,
              width: 30.w,
            ),
            onPressed: () {
              //TODO: Add new contact
            },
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
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: ColorName.grayBE, width: 1.w),
              ),
              child: TextField(
                cursorColor: ColorName.black,
                style: TextStyle(color: ColorName.black, fontSize: 17.sp),
                onChanged: context.read<ContactCubit>().updateSearchQuery,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: ColorName.transparent,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  hintText: context.s.search,
                  hintStyle: TextStyle(
                    color: ColorName.grayBE,
                    fontSize: 17.sp,
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(11.w),
                    child: Assets.icons.icSearch.svg(
                      color: ColorName.black,
                      width: 22.w,
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 11.h),
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: BlocBuilder<ContactCubit, ContactState>(
                builder: (context, state) {
                  if (state.isEmpty) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const ContactEmptyState(),
                        SizedBox(height: 40.h),
                        const ShareCardButton(),
                        SizedBox(height: 60.h),
                      ],
                    );
                  }

                  return ListView.builder(
                    itemCount: 0,
                    itemBuilder: (context, index) {
                      return const SizedBox.shrink();
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
