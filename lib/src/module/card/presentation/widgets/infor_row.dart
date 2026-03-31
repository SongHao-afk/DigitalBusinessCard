part of '../card_tab.dart';

class InforRow extends StatelessWidget {
  final SvgGenImage icon;
  final String text;
  const InforRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w).copyWith(bottom: 12.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(50.r),
            ),
            child: icon.svg(color: Colors.white, width: 18.w),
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
