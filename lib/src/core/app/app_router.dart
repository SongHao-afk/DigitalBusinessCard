import 'package:auto_route/auto_route.dart';
import 'package:digital_business_card/src/module/contact/contact_tab.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';

import '../../module/create_card/presentation/create_card_page.dart';
import '../../module/home/presentation/home_page.dart';
import '../../module/onboarding/onboarding_page.dart';
import 'splash_page.dart';

part 'app_router.gr.dart';

@singleton
@AutoRouterConfig(replaceInRouteName: 'Screen|Page|Tab,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, path: '/'),
    AutoRoute(page: OnboardingRoute.page, ),
    AutoRoute(page: HomeRoute.page),
    AutoRoute(page: ContactRoute.page),
    AutoRoute(page: CreateCardRoute.page)
  ];
}