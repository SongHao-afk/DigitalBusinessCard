// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart'; 
// import '../../../../../generated/colors.gen.dart';
// import '../../../../common/extension/context_x.dart';  
// import '../../../../common/widgets/app_text.dart'; 

// class SettingsSection extends StatelessWidget {
//   const SettingsSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppText(
//           context.s.settings, 
//           fontSize: 18.sp, 
//           fontWeight: FontWeight.bold,
//           textColor: ColorName.black07, 
//         ),
//         SizedBox(height: 16.h), 

//         _buildSettingTile(
//           context: context,
//           title: context.s.add_where_we_met, 
//           subtitle: context.s.add_where_we_met_desc,
//           hasPremium: false,
//         ),
        
//         Divider(height: 32.h, color: ColorName.grayF9), 

//         _buildSettingTile(
//           context: context,
//           title: context.s.remove_blinq_branding,
//           subtitle: context.s.remove_blinq_branding_desc,
//           hasPremium: true,
//         ),

//         SizedBox(height: 40.h),
//       ],
//     );
//   }

//   Widget _buildSettingTile({
//     required BuildContext context,
//     required String title,
//     required String subtitle,
//     bool hasPremium = false,
//   }) {
//     return ListTile(
//       contentPadding: EdgeInsets.zero,
//       title: Row(
//         children: [
//           Expanded(
//             child: AppText(
//               title,
//               fontWeight: FontWeight.w500,
//               fontSize: 14.sp,
//               textColor: ColorName.black, 
//             ),
//           ),
//           if (hasPremium) ...[
//             SizedBox(width: 8.w), 
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
//               decoration: BoxDecoration(
//                 color: ColorName.bluePremium.withOpacity(0.1), 
//                 borderRadius: BorderRadius.circular(12.w),
//               ),
//               child: AppText(
//                 'Premium',
//                 textColor: ColorName.bluePremium,
//                 fontSize: 10.sp,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ]
//         ],
//       ),
//       subtitle: AppText(
//         subtitle,
//         fontSize: 12.sp,
//         textColor: ColorName.grayBE,
//       ),
//       trailing: Switch(
//         value: false,
//         onChanged: (v) {},
//         activeColor: ColorName.primary,
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generated/colors.gen.dart';
import '../../../../common/extension/context_x.dart';
import '../../../../common/widgets/app_text.dart';
import '../../cubit/create_card_cubit.dart';

class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateCardCubit, CreateCardState>(
      buildWhen: (p, c) => p.isAddWhereWeMet != c.isAddWhereWeMet || 
                           p.isRemoveBranding != c.isRemoveBranding,
      builder: (context, state) {
        final cubit = context.read<CreateCardCubit>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(context.s.settings, fontSize: 18.sp, fontWeight: FontWeight.bold),
            SizedBox(height: 16.h),
            _buildSettingTile(
              title: context.s.add_where_we_met,
              subtitle: context.s.add_where_we_met_desc,
              value: state.isAddWhereWeMet,
              onChanged: cubit.toggleWhereWeMet,
            ),
            Divider(height: 32.h, color: ColorName.grayF9),
            _buildSettingTile(
              title: context.s.remove_blinq_branding,
              subtitle: context.s.remove_blinq_branding_desc,
              value: state.isRemoveBranding,
              onChanged: cubit.toggleRemoveBranding,
              hasPremium: true,
            ),
          ],
        );
      },
    );
  }

  Widget _buildSettingTile({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    bool hasPremium = false,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Row(
        children: [
          Expanded(child: AppText(title, fontWeight: FontWeight.w500, fontSize: 14.sp)),
          if (hasPremium) _buildPremiumBadge(),
        ],
      ),
      subtitle: AppText(subtitle, fontSize: 12.sp, textColor: ColorName.grayBE),
      trailing: Switch(value: value, onChanged: onChanged, activeColor: ColorName.primary),
    );
  }

  Widget _buildPremiumBadge() {
    return Container(
      margin: EdgeInsets.only(left: 8.w),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: ColorName.bluePremium.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.w),
      ),
      child: AppText('Premium', textColor: ColorName.bluePremium, fontSize: 10.sp, fontWeight: FontWeight.bold),
    );
  }
}