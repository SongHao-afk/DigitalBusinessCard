import 'package:auto_route/auto_route.dart';
import 'package:digital_business_card/src/common/extension/string_x.dart';
import 'package:digital_business_card/src/common/widgets/app_button.dart';
import 'package:digital_business_card/src/common/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common/utils/app_dialog_helper.dart';
import '../../common/widgets/app_dialog.dart';

@RoutePage()
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppText('onboarding page', textCase: TextCaseType.lower),
            AppButton(
              title: 'Continue',
              onPressed: () {
                dialogHelpers.show(
                  context,
                  child: AppDialog(
                    title: 'Confirm',
                    icon: const Icon(Icons.warning),
                    child: AppText('Are you sure you want to continue?'),
                    onTap: () {},
                  ),
                );
              },
              buttonType: ButtonType.outline,
              margin: EdgeInsets.only(top: 24.h),
            ),
          ],
        ),
      ),
    );
  }
}
