import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generated/assets.gen.dart';
import '../../../../../generated/colors.gen.dart';
import '../../../../common/extension/context_x.dart';
import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/app_text.dart';
import '../../cubit/image_layout_cubit.dart';

class ImageLayoutSection extends StatelessWidget {
  const ImageLayoutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<ImageLayoutCubit>();

    double profilePhotoHeight = 120.h;
    double companyPhotoHeight = 90.h;
    double coverPhotoHeight = 200.h;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            context.s.images_layout,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            textColor: ColorName.black07,
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
            ).copyWith(bottom: 16.h),
          ),

          BlocBuilder<ImageLayoutCubit, ImageLayoutState>(
            builder: (context, state) {
              return SizedBox(
                height:
                    coverPhotoHeight +
                    (cubit.hasAtLeastTwoPhotos ? profilePhotoHeight / 2 : 0),
                child: Stack(
                  children: [
                    //cover photo
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 0,
                      child: Stack(
                        children: [
                          Container(
                            height: coverPhotoHeight,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: ColorName.gray33,
                              image: cubit.hasPhoto
                                  ? DecorationImage(
                                      image: FileImage(
                                        File(
                                          cubit.getImagePathForCoverPhoto() ??
                                              '',
                                        ),
                                      ),
                                      fit: BoxFit.cover,
                                    )
                                  : null,
                            ),
                            child: !cubit.hasPhoto
                                ? Center(
                                    child: Icon(
                                      Icons.image,
                                      color: ColorName.grayBE,
                                      size: 50.sp,
                                    ),
                                  )
                                : null,
                          ),
                          Positioned(
                            right: 10.w,
                            top: 10.h,
                            child: _buildEditButton(() {
                              context.read<ImageLayoutCubit>().editCoverPhoto();
                            }),
                          ),
                        ],
                      ),
                    ),
                    if (cubit.hasAtLeastTwoPhotos)
                      Positioned(
                        right: 20.w,
                        left: 20.w,
                        bottom: 0,
                        child: Row(
                          mainAxisAlignment:
                              cubit.hasProfilePhoto && cubit.hasCompanyPhoto
                              ? MainAxisAlignment.spaceBetween
                              : MainAxisAlignment.start,
                          children: [
                            //profile photo
                            if (cubit.hasProfilePhoto)
                              Stack(
                                children: [
                                  Container(
                                    width: profilePhotoHeight,
                                    height: profilePhotoHeight,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: ColorName.white,
                                        width: 2.w,
                                      ),
                                      image: DecorationImage(
                                        image: FileImage(
                                          File(state.profileImagePath ?? ''),
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    right: 0,
                                    bottom: 0,
                                    child: _buildEditButton(() {
                                      context
                                          .read<ImageLayoutCubit>()
                                          .pickProfilePicture();
                                    }),
                                  ),
                                ],
                              ),
                            //company photo
                            if (cubit.hasCompanyPhoto && cubit.hasCoverPhoto)
                              Stack(
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(right: 8, top: 8),
                                    width: companyPhotoHeight * 1.8,
                                    height: companyPhotoHeight,
                                    decoration: BoxDecoration(
                                      color: ColorName.gray33,
                                      borderRadius: BorderRadius.circular(8.r),
                                      border: Border.all(
                                        color: ColorName.white,
                                        width: 2.w,
                                      ),
                                      image: DecorationImage(
                                        image: FileImage(
                                          File(state.companyLogoPath ?? ''),
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    right: 0,
                                    top: 0,
                                    child: _buildEditButton(() {
                                      context
                                          .read<ImageLayoutCubit>()
                                          .pickCompanyLogo();
                                    }),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              );
            },
          ),

          SizedBox(height: 16.h),

          // Image selection buttons
          if (!cubit.hasAllThreePhotos)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: BlocBuilder<ImageLayoutCubit, ImageLayoutState>(
                  builder: (context, state) {
                    return Row(
                      children: [
                        if (!cubit.hasProfilePhoto)
                          _buildImageButton(
                            context.s.profile_picture,
                            () => context
                                .read<ImageLayoutCubit>()
                                .pickProfilePicture(),
                          ),
                        if (!cubit.hasCompanyPhoto)
                          _buildImageButton(
                            context.s.company_logo,
                            () => context
                                .read<ImageLayoutCubit>()
                                .pickCompanyLogo(),
                          ),
                        if (!cubit.hasCoverPhoto)
                          _buildImageButton(
                            context.s.cover_photo,
                            () => context
                                .read<ImageLayoutCubit>()
                                .pickCoverPhoto(),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          SizedBox(height: 12.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AppButton(
              title: context.s.change_image_layout,
              onPressed: () {
                //TODO: change layout
              },
              buttonType: ButtonType.outline,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageButton(String label, VoidCallback onTap) {
    return Padding(
      padding: EdgeInsets.only(right: 10.w),
      child: ActionChip(
        onPressed: onTap,
        avatar: Assets.icons.icAdd.svg(width: 18.w, color: ColorName.primary),
        label: AppText(label, fontSize: 13),
        backgroundColor: ColorName.grayE5,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.w),
        ),
      ),
    );
  }

  Widget _buildEditButton(VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 40.w,
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: ColorName.white,
          shape: BoxShape.circle,
          border: Border.all(color: ColorName.primary, width: 0.5.w),
        ),
        child: Assets.icons.icEdit.svg(color: ColorName.primary),
      ),
    );
  }
}
