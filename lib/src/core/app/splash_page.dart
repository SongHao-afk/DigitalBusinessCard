import 'package:auto_route/auto_route.dart';
import 'package:digital_business_card/src/common/widgets/app_text.dart';
import 'package:flutter/material.dart';
import '../../../generated/colors.gen.dart';
import '../../common/constants/ui_const.dart';
import '../../common/utils/getit_utils.dart';
import '../datasource/local/storage.dart';
import 'app_router.dart';

@RoutePage()
class SplashPage extends StatelessWidget {
  SplashPage({super.key}) {
    fetchAll();
  }

  fetchAll() async {
    await Future.delayed(Duration(seconds: 3));

    final isFirstTimeOnApp = AppStorage.isFirstTimeOnApp;
    if (isFirstTimeOnApp) {
      AppStorage.setFirstTimeOnApp(false);
      return getIt<AppRouter>().replaceAll([HomeRoute()]);
    }
    getIt<AppRouter>().replaceAll([HomeRoute()]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorName.primary,
      body: Center(
        child: AppText(
          UIConst.appName,
          textColor: ColorName.white,
          fontSize: 24,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
