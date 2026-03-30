// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import '../../../../../generated/colors.gen.dart';
// import '../../../../common/extension/context_x.dart';
// import '../../../../common/widgets/app_text.dart';

// class ColorSelectorSection extends StatefulWidget {
//   const ColorSelectorSection({super.key});

//   @override
//   State<ColorSelectorSection> createState() => _ColorSelectorSectionState();
// }

// class _ColorSelectorSectionState extends State<ColorSelectorSection> {
//   int _selectedIndex = 0;

//   final colors = [
//     ColorName.bluePremium,   
//     ColorName.black,           
//     ColorName.selectorRed,    
//     ColorName.selectorOrange, 
//     ColorName.selectorYellow, 
//     ColorName.selectorBrown,  
//     ColorName.selectorGreen,  
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppText(
//           context.s.card_style, 
//           fontSize: 18.sp,
//           fontWeight: FontWeight.bold, 
//           textColor: ColorName.black07, 
//         ),
//         SizedBox(height: 16.h),
//         SizedBox(
//           height: 50.h,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: colors.length,
//             itemBuilder: (context, index) {
//               bool isSelected = index == _selectedIndex;

//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     _selectedIndex = index;
//                   });
//                 },
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 200), 
//                   margin:  EdgeInsets.only(right: 15.w),
//                   padding:  EdgeInsets.all(3.w),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     border: isSelected
//                         ? Border.all(color: ColorName.black, width: 2.w)
//                         : Border.all(color: ColorName.transparent, width: 2.w),
//                   ),
//                   child: CircleAvatar(
//                     backgroundColor: colors[index],
//                     radius: 18.w,
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../generated/colors.gen.dart';
import '../../../../common/extension/context_x.dart';
import '../../../../common/widgets/app_text.dart';
import '../../cubit/create_card_cubit.dart';

class ColorSelectorSection extends StatelessWidget {
  const ColorSelectorSection({super.key});

  final List<Color> colors = const [
    ColorName.bluePremium,
    ColorName.black,
    ColorName.selectorRed,
    ColorName.selectorOrange,
    ColorName.selectorYellow,
    ColorName.selectorBrown,
    ColorName.selectorGreen,
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          context.s.card_style,
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          textColor: ColorName.black07,
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 50.h,
          // Sử dụng BlocBuilder để rebuild khi state thay đổi
          child: BlocBuilder<CreateCardCubit, CreateCardState>(
            buildWhen: (p, c) => p.selectedColorIndex != c.selectedColorIndex,
            builder: (context, state) {
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: colors.length,
                itemBuilder: (context, index) {
                  bool isSelected = index == state.selectedColorIndex;

                  return GestureDetector(
                    onTap: () => context.read<CreateCardCubit>().selectColor(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: EdgeInsets.only(right: 15.w),
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? ColorName.black : Colors.transparent,
                          width: 2.w,
                        ),
                      ),
                      child: CircleAvatar(
                        backgroundColor: colors[index],
                        radius: 18.w,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}