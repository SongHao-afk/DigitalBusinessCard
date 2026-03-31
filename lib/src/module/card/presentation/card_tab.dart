import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../generated/assets.gen.dart';
import '../../../../generated/colors.gen.dart';
import '../../../common/constants/ui_const.dart';
import '../../../common/extension/context_x.dart';
import '../../../common/widgets/app_button.dart';
import '../../../common/widgets/app_text.dart';
import '../../../core/app/app_router.dart';

part 'widgets/infor_row.dart';

class CardTab extends StatefulWidget {
  const CardTab({super.key});

  @override
  State<CardTab> createState() => _CardTabState();
}

class _CardTabState extends State<CardTab> {
  late DraggableScrollableController _sheetController;

  @override
  void initState() {
    super.initState();
    _sheetController = DraggableScrollableController();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = context.mediaQuery.size.height;
    final qrSize = screenHeight * 0.2;
    final topPadding = context.mediaQuery.padding.top + 16.h;

    final initialSize = 1 - (qrSize + topPadding) / screenHeight;

    final safeInitialSize = initialSize.clamp(0.5, 0.8);

    final snapSizes = [safeInitialSize, 1.0];

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              //TODO: Edit card
            },
            icon: Assets.icons.icEdit.svg(
              width: UIConst.iconSize.w,
              color: ColorName.black,
            ),
          ),
          IconButton(
            onPressed: () => context.router.push(CreateCardRoute()),
            icon: Assets.icons.icAdd.svg(
              width: UIConst.iconSize.w,
              color: ColorName.black,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          //QR code
          //TODO: Replace with real QR code widget
          Align(
            alignment: Alignment.topCenter,
            child: Icon(Icons.qr_code, size: 160.h, color: Colors.black),
          ),
          //Card info
          AnimatedBuilder(
            animation: _sheetController,
            builder: (context, child) {
              double size = _sheetController.isAttached
                  ? _sheetController.size
                  : 0.75;

              double t = (size - safeInitialSize) / (1 - safeInitialSize);
              t = t.clamp(0, 1); //=0 when collapsed, =1 when expanded

              return DraggableScrollableSheet(
                controller: _sheetController,
                initialChildSize: safeInitialSize,
                minChildSize: safeInitialSize,
                maxChildSize: 1.0,
                snap: true,
                snapSizes: snapSizes,
                builder: (context, scrollController) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w * (1 - t)),
                    decoration: BoxDecoration(
                      color: ColorName.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20.r * (1 - t)),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12.withValues(
                            alpha: 0.1 * (1 - t),
                          ),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: ListView(
                      controller: scrollController,
                      children: [
                        //image
                        Container(
                          height: 200.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: ColorName.primary,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20.r * (1 - t)),
                              topRight: Radius.circular(20.r * (1 - t)),
                            ),
                          ),
                          child: Center(
                            child: AppText(
                              'T',
                              fontSize: 80,
                              textColor: ColorName.whiteFE,
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        AppText(
                          'Truc Pham',
                          fontSize: 20,
                          textColor: ColorName.black07,
                          textAlign: TextAlign.start,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                        ),
                        SizedBox(height: 8.h),

                        AppText(
                          'Mobile',
                          fontSize: 16,
                          textColor: ColorName.black07,
                          textAlign: TextAlign.start,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                        ),

                        SizedBox(height: 8.h),

                        AppText(
                          'FAU',
                          fontSize: 16,
                          textColor: ColorName.black07,
                          textAlign: TextAlign.start,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                        ),

                        SizedBox(height: 24.h),

                        InforRow(
                          icon: Assets.icons.icEmail,
                          text: 'email@gmail.com',
                        ),
                        InforRow(
                          icon: Assets.icons.icPhone,
                          text: '0363 614 059',
                        ),
                        InforRow(icon: Assets.icons.icLink, text: 'fau.com'),

                        SizedBox(height: 100.h),
                      ],
                    ),
                  );
                },
              );
            },
          ),
          //Share button
          Positioned(
            left: 16.w,
            right: 16.w,
            bottom: 20.h,
            child: SafeArea(
              child: AppButton(
                title: context.s.share,
                width: context.isPhone ? 100.w : 60.w,
                onPressed: () {
                  //TODO: Share card
                },
                style: AppButtonStyle(
                  backgroundColor: ColorName.black07,
                  textColor: ColorName.whiteFE,
                  radius: 50.r,
                ),
                prefixIcon: Assets.icons.icShare.svg(
                  width: UIConst.iconSize.w,
                  color: ColorName.whiteFE,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
