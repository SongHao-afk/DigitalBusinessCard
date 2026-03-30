import 'dart:io'; 

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../generated/assets.gen.dart';
import '../../../../../generated/colors.gen.dart';
import '../../../../common/extension/context_x.dart';
import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/app_text.dart'; 

class ImageLayoutSection extends StatefulWidget {
  const ImageLayoutSection({super.key});

  @override
  State<ImageLayoutSection> createState() => _ImageLayoutSectionState();
}

class _ImageLayoutSectionState extends State<ImageLayoutSection> {
  final ImagePicker _picker = ImagePicker();
  File? _image; 

  Future<void> _pickImage() async {
    final XFile? selectedImage = await _picker.pickImage(
      source: ImageSource.gallery, 
      maxWidth: 1080,
      maxHeight: 1080,
    );

    if (selectedImage != null) {
      setState(() {
        _image = File(selectedImage.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          context.s.images_layout, 
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          textColor: ColorName.black07, 
        ),
        SizedBox(height: 16.h),
        
        Container(
          height: 150.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: ColorName.gray33,
            borderRadius: BorderRadius.circular(12.w),
            image: _image != null 
              ? DecorationImage(image: FileImage(_image!), fit: BoxFit.cover)
              : null,
          ),
          child: _image == null 
            ? Center(child: Icon(Icons.image, color: ColorName.grayBE, size: 50.sp))
            : null,
        ),
        
        SizedBox(height: 16.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildImageButton(context.s.profile_picture, _pickImage),
              _buildImageButton(context.s.company_logo, _pickImage),
              _buildImageButton(context.s.cover_photo, _pickImage),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        
        AppButton(
          title: context.s.change_image_layout, 
          onPressed: _pickImage,
          buttonType: ButtonType.outline, 
        ),
      ],
    );
  }
  Widget _buildImageButton(String label, VoidCallback onTap) {
    return Container(
      margin: EdgeInsets.only(right: 10.w),
      child: ActionChip(
        onPressed: onTap, 
        avatar: Assets.icons.icAdd.svg( 
          width: 18.w, 
          height: 18.h, 
          color: ColorName.primary, 
        ),
        label: AppText(label, fontSize: 13.sp), 
        backgroundColor: ColorName.grayF9, 
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.w),
        ),
      ),
    );
  }
}