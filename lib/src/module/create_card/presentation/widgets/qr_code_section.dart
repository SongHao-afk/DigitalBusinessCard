import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../generated/colors.gen.dart';
import '../../../../common/extension/context_x.dart';
import '../../../../common/widgets/app_text.dart';
import '../../cubit/qr_code_cubit.dart';

class QrCodeSection extends StatelessWidget {
  const QrCodeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            context.s.qr_code,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            textColor: ColorName.black07,
          ),
          SizedBox(height: 16.h),
          Center(
            child: Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: ColorName.white,
                borderRadius: BorderRadius.circular(20.w),
                border: Border.all(color: ColorName.grayBE),
              ),
              //TODO: display real QR code
              child: Icon(
                Icons.qr_code_2,
                size: 200.sp,
                color: ColorName.black,
              ),
            ),
          ),
          SizedBox(height: 16.h),

          Padding(
            padding: EdgeInsets.only(left: 16.w),
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              title: Row(
                children: [
                  Expanded(
                    child: AppText(
                      context.s.add_logo_qr,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      textAlign: TextAlign.left,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 2.h,
                    ),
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
                  ),
                ],
              ),
              subtitle: AppText(
                context.s.customize_qr_desc,
                fontSize: 12,
                textColor: ColorName.grayBE,
                textAlign: TextAlign.left,
              ),
              trailing: BlocBuilder<QrCodeCubit, QrCodeState>(
                builder: (context, state) {
                  return Switch(
                    value: state.isAddLogoQr,
                    onChanged: (v) {
                      context.read<QrCodeCubit>().toggleLogoQr(v);
                    },
                    activeThumbColor: ColorName.primary,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
