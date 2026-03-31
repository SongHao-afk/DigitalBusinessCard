import 'package:digital_business_card/src/common/constants/ui_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generated/colors.gen.dart';
import '../../../../common/extension/context_x.dart';
import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/app_text.dart';
import '../../cubit/personal_details_cubit.dart';

class PersonalDetailsSection extends StatelessWidget {
  const PersonalDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PersonalDetailsCubit>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            context.s.personal_details,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            textColor: ColorName.black07,
            padding: EdgeInsets.only(bottom: 16.h),
          ),
          _buildTextField(
            context,
            context.s.full_name,
            isRequired: true,
            onChanged: cubit.updateFullName,
          ),
          _buildTextField(
            context,
            context.s.job_title,
            onChanged: cubit.updateJobTitle,
          ),
          _buildTextField(
            context,
            context.s.department,
            onChanged: cubit.updateDepartment,
          ),
          _buildTextField(
            context,
            context.s.company,
            onChanged: cubit.updateCompany,
          ),
          _buildTextField(
            context,
            context.s.headline,
            onChanged: cubit.updateHeadline,
          ),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  context,
                  context.s.accreditations,
                  onChanged: cubit.updateAccreditations,
                ),
              ),
              SizedBox(width: 16.w),
              AppButton(
                width: 80.w,
                onPressed: () {
                  //TODO: add accreditation
                },
                title: context.s.add,
                style: AppButtonStyle(radius: 12.r),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    BuildContext context,
    String label, {
    bool isRequired = false,
    required Function(String) onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: TextFormField(
        onChanged: onChanged,
        style: context.textTheme.regular.copyWith(color: ColorName.black),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: context.textTheme.displayMedium.copyWith(
            color: ColorName.grayBE,
          ),
          suffixIcon: isRequired
              ? Icon(
                  Icons.keyboard_arrow_down,
                  color: ColorName.primary,
                  size: UIConst.defaultFontSize.w,
                )
              : null,
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: ColorName.black07, width: 0.3.w),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: ColorName.black, width: 0.8.w),
          ),
        ),
      ),
    );
  }
}
