import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generated/colors.gen.dart';
import '../../../../common/extension/context_x.dart';
import '../../../../common/widgets/app_text.dart';
import '../../cubit/settings_section_cubit.dart';

class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsSectionCubit, SettingsSectionState>(
      buildWhen: (p, c) =>
          p.isSelectedWhereWeMeet != c.isSelectedWhereWeMeet ||
          p.isSelectedRemoveBranding != c.isSelectedRemoveBranding,
      builder: (context, state) {
        final cubit = context.read<SettingsSectionCubit>();
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                context.s.settings,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: 16.h),
              _buildSettingTile(
                title: context.s.add_where_we_met,
                subtitle: context.s.add_where_we_met_desc,
                value: state.isSelectedWhereWeMeet,
                onChanged: cubit.toggleWhereWeMet,
              ),
              Divider(height: 32.h, color: ColorName.grayF9),
              _buildSettingTile(
                title: context.s.remove_blinq_branding,
                subtitle: context.s.remove_blinq_branding_desc,
                value: state.isSelectedRemoveBranding,
                onChanged: cubit.toggleRemoveBranding,
                hasPremium: true,
              ),
            ],
          ),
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
    return Padding(
      padding: EdgeInsets.only(left: 16.w),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Row(
          children: [
            Expanded(
              child: AppText(
                title,
                fontWeight: FontWeight.w500,
                fontSize: 14,
                textAlign: TextAlign.left,
              ),
            ),
            if (hasPremium) _buildPremiumBadge(),
          ],
        ),
        subtitle: AppText(
          subtitle,
          fontSize: 12,
          textColor: ColorName.grayBE,
          textAlign: TextAlign.left,
        ),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: ColorName.primary,
        ),
      ),
    );
  }

  Widget _buildPremiumBadge() {
    return Container(
      margin: EdgeInsets.only(left: 8.w),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: ColorName.blue219.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.w),
      ),
      child: AppText(
        'Premium',
        textColor: ColorName.blue219,
        fontSize: 10,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
