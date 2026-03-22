import 'package:digital_business_card/src/common/widgets/app_button.dart';
import 'package:digital_business_card/src/module/create_card/presentation/create_card_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../generated/assets.gen.dart';
import '../../../../generated/colors.gen.dart';
import '../../common/constants/ui_const.dart';
import '../../common/extension/context_x.dart';
import '../../common/widgets/app_text.dart';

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
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              //TODO: Edit card
            },
            icon: const Icon(Icons.edit),
          ),
          IconButton(
            onPressed: () {
              print("Button Add clicked!");
              Navigator.push(
                context,
                
                MaterialPageRoute(builder: (context) => const CreateCardPage()),
              );
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Stack(
        children: [
          //QR code
          Align(
            alignment: Alignment.topCenter,
            child: Icon(Icons.qr_code, size: 160.w, color: Colors.black),
          ),
          //Card info
          AnimatedBuilder(
            animation: _sheetController,
            builder: (context, child) {
              double size = _sheetController.isAttached
                  ? _sheetController.size
                  : 0.75;

              double t = (size - 0.75) / (1 - 0.75);
              t = t.clamp(0, 1); //=0 when collapsed, =1 when expanded

              return DraggableScrollableSheet(
                controller: _sheetController,
                initialChildSize: 0.75,
                minChildSize: 0.75,
                maxChildSize: 1.0,
                snap: true,
                snapSizes: const [0.75, 1.0],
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
                          color: Colors.black12.withValues(alpha: 0.1 * (1 - t)),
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

                        _buildItem(Icons.email, 'email@gmail.com'),
                        _buildItem(Icons.phone, '0363 614 059'),
                        _buildItem(Icons.web, 'fau.com'),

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
                width: 100.w,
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

  Widget _buildItem(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(bottom: 12.h),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.black87,
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: AppText(
              text,
              fontSize: 14,
              textColor: ColorName.black07,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}
