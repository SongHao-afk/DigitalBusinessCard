part of '../card_tab.dart';

class InforRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const InforRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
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
