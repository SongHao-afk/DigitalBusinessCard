import 'package:auto_route/auto_route.dart';
import 'package:digital_business_card/src/module/create_card/presentation/create_card_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../generated/assets.gen.dart';
import '../../../../generated/colors.gen.dart';
import '../../../common/constants/ui_const.dart';
import '../../../common/extension/context_x.dart';
import '../../card/presentation/card_tab.dart';
import '../../contact/contact_tab.dart';
import '../../scan/presentation/scan_bottomsheet.dart';
import '../cubit/home_cubit.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color _iconColor(int index, int currentIndex) {
    return index == currentIndex ? ColorName.primary : ColorName.grayBE;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(
            index: state.currentIndex,
            children: [
              const CardTab(),
              const SizedBox.shrink(),
              const CreateCardPage(),
              const ContactTab(),
            ],
          ),

          bottomNavigationBar: BottomNavigationBar(
            currentIndex: state.currentIndex,
            onTap: (index) {
              if (index == 1) {
                _showScanBottomSheet(context);
                return;
              }

              context.read<HomeCubit>().setTabIndex(index);
            },
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon: Assets.icons.icCard.svg(
                  width: UIConst.iconSize.w,
                  color: _iconColor(0, state.currentIndex),
                ),
                label: context.s.my_cards,
              ),
              BottomNavigationBarItem(
                icon: Assets.icons.icScan.svg(
                  width: UIConst.iconSize.w,
                  color: _iconColor(1, state.currentIndex),
                ),
                label: context.s.scan_card,
              ),
              BottomNavigationBarItem(
                icon: Assets.icons.icNote.svg(
                  width: UIConst.iconSize.w,
                  color: _iconColor(2, state.currentIndex),
                ),
                label: context.s.ai_note_taker,
              ),
              BottomNavigationBarItem(
                icon: Assets.icons.icContact.svg(
                  width: UIConst.iconSize.w,
                  color: _iconColor(3, state.currentIndex),
                ),
                label: context.s.contacts,
              ),
            ],
          ),
        );
      },
    );
  }

  void _showScanBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: ColorName.black07,
      constraints: const BoxConstraints(maxWidth: double.infinity),
      builder: (context) {
        return ScanBottomSheet();
      },
    );
  }
}
