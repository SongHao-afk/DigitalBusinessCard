import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generated/assets.gen.dart';
import '../../../../../generated/colors.gen.dart';
import '../../../../common/extension/context_x.dart';
import '../../../../common/widgets/app_text.dart';

class SocialLinksGrid extends StatelessWidget {
  const SocialLinksGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> socialItems = [
      {'icon': Assets.icons.icPhone, 'label': 'Phone Number'}, 
      {'icon': Assets.icons.icEmail, 'label': 'Email'},
      {'icon': Assets.icons.icLink, 'label': 'Link'},
      {'icon': Assets.icons.icAddress, 'label': 'Address'},
      {'icon': Assets.icons.icWebsite, 'label': 'Company Website'},
      {'icon': Assets.icons.icLinkedin, 'label': 'LinkedIn'},
      {'icon': Assets.icons.icIns, 'label': 'Instagram'},
      // {'icon': Assets.icons.icX, 'label': 'X'},
      // {'icon': Assets.icons.icCalendar, 'label': 'Calendly'},
      {'icon': Assets.icons.icFb, 'label': 'Facebook'},
      {'icon': Assets.icons.icThreads, 'label': 'Threads'},
      {'icon': Assets.icons.icYtb, 'label': 'YouTube'},
      {'icon': Assets.icons.icWhatsap, 'label': 'WhatsApp'},
      {'icon': Assets.icons.icSnapchat, 'label': 'Snapchat'},
      {'icon': Assets.icons.icTiktok, 'label': 'TikTok'},
      {'icon': Assets.icons.icGithub, 'label': 'GitHub'},
      {'icon': Assets.icons.icYelp, 'label': 'Yelp'},
      {'icon': Assets.icons.icVenmo, 'label': 'Venmo'},
      {'icon': Assets.icons.icDiscord, 'label': 'Discord'},
      {'icon': Assets.icons.icSkype, 'label': 'Skype'},
      {'icon': Assets.icons.icTelegram, 'label': 'Telegram'},
      {'icon': Assets.icons.icTwitch, 'label': 'Twitch'},
    ];

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h), 
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w), 
            decoration: BoxDecoration(
                color: ColorName.white,
                borderRadius: BorderRadius.circular(10.w),
                boxShadow: [
                  BoxShadow(
                    color: ColorName.black.withOpacity(0.05),
                    blurRadius: 4.w,
                    offset: Offset(0, 2.h),
                  )
                ]),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  context.s.tap_to_add_field, 
                  fontWeight: FontWeight.bold,
                  fontSize: 15.sp, 
                  textColor: ColorName.black,
                ),
                SizedBox(width: 8.w),
                Assets.icons.icAdd.svg( 
                  width: 20.w,
                  height: 20.h,
                  color: ColorName.black,
                ),
              ],
            ),
          ),
        ),

        Container(
          width: double.infinity,
          color: ColorName.grayE5, 
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 30.h,
              crossAxisSpacing: 10.w,
              childAspectRatio: 0.85,
            ),
            itemCount: socialItems.length,
            itemBuilder: (context, index) {
              final item = socialItems[index];
              return Column(
                children: [
                  CircleAvatar(
                    radius: 28.w,
                    backgroundColor: ColorName.gray33,
                    child: (item['icon'] as SvgGenImage).svg( 
                      width: 26.w,
                      height: 26.h,
                      color: ColorName.white,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  AppText(
                    item['label'] as String, 
                    textAlign: TextAlign.center,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                    textColor: ColorName.black,
                    maxLines: 2,
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}