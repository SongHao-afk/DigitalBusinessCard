// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart'; 
// import '../../../../../generated/colors.gen.dart';
// import '../../../../common/extension/context_x.dart'; 
// import '../../../../common/widgets/app_button.dart'; 
// import '../../../../common/widgets/app_text.dart'; 

// class PersonalDetailsSection extends StatelessWidget {
//   const PersonalDetailsSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppText(
//           context.s.personal_details, 
//           fontSize: 18.sp, 
//           fontWeight: FontWeight.bold,
//           textColor: ColorName.black07, 
//         ),
//         SizedBox(height: 10.h), 
        
//         _buildTextField(context, context.s.full_name, isRequired: true),
//         _buildTextField(context, context.s.job_title),
//         _buildTextField(context, context.s.department),
//         _buildTextField(context, context.s.company),
//         _buildTextField(context, context.s.headline),
        
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             Expanded(
//               child: _buildTextField(context, context.s.accreditations),
//             ),
//             SizedBox(width: 16.w), 
//             Padding(
//               padding: EdgeInsets.only(bottom: 4.h), 
//               child: SizedBox(
//                 height: 36.h,
//                 width: 70.w,
//                 child: AppButton( 
//                   onPressed: () {},
//                   title: context.s.add,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildTextField(BuildContext context, String label, {bool isRequired = false}) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 8.h),
//       child: TextFormField(
//         style: TextStyle(fontSize: 14.sp),
//         decoration: InputDecoration(
//           labelText: label,
//           labelStyle: TextStyle(color: ColorName.grayBE, fontSize: 14.sp), 
//           filled: false, 
//           contentPadding: EdgeInsets.symmetric(vertical: 8.h),
          
//           suffixIcon: isRequired 
//               ? Icon(
//                   Icons.keyboard_arrow_down, 
//                   color: ColorName.orangeArrow, 
//                   size: 30.sp, 
//                 ) 
//               : null,
          
//           enabledBorder: UnderlineInputBorder(
//             borderSide: BorderSide(color: ColorName.black07, width: 1.0.w),
//           ),
          
//           focusedBorder: UnderlineInputBorder(
//             borderSide: BorderSide(color: ColorName.black, width: 1.5.w),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generated/colors.gen.dart';
import '../../../../common/extension/context_x.dart';
import '../../../../common/widgets/app_button.dart';
import '../../../../common/widgets/app_text.dart';
import '../../cubit/create_card_cubit.dart';

class PersonalDetailsSection extends StatelessWidget {
  const PersonalDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateCardCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          context.s.personal_details,
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          textColor: ColorName.black07,
        ),
        SizedBox(height: 10.h),
        _buildTextField(context, context.s.full_name, isRequired: true, 
            onChanged: cubit.updateFullName),
        _buildTextField(context, context.s.job_title, 
            onChanged: cubit.updateJobTitle),
        _buildTextField(context, context.s.department, 
            onChanged: cubit.updateDepartment),
        _buildTextField(context, context.s.company, 
            onChanged: cubit.updateCompany),
        _buildTextField(context, context.s.headline, 
            onChanged: cubit.updateHeadline),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: _buildTextField(context, context.s.accreditations, 
                  onChanged: cubit.updateAccreditations),
            ),
            SizedBox(width: 16.w),
            Padding(
              padding: EdgeInsets.only(bottom: 4.h),
              child: SizedBox(
                height: 36.h,
                width: 70.w,
                child: AppButton(onPressed: () {}, title: context.s.add),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField(BuildContext context, String label,
      {bool isRequired = false, required Function(String) onChanged}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: TextFormField(
        onChanged: onChanged,
        style: TextStyle(fontSize: 14.sp),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: ColorName.grayBE, fontSize: 14.sp),
          suffixIcon: isRequired
              ? Icon(Icons.keyboard_arrow_down, color: ColorName.orangeArrow, size: 30.sp)
              : null,
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: ColorName.black07, width: 1.0.w),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: ColorName.black, width: 1.5.w),
          ),
        ),
      ),
    );
  }
}