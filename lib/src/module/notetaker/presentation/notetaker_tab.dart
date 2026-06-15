import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:digital_business_card/generated/colors.gen.dart';
import 'package:digital_business_card/src/common/utils/getit_utils.dart';
import '../cubit/notetaker_cubit.dart';
import 'widgets/ai_mockup_chat.dart';
import 'widgets/ai_notetaker_actions.dart';

class NotetakerTab extends StatelessWidget {
  const NotetakerTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NotetakerCubit>(),
      child: const _NotetakerTabView(),
    );
  }
}

class _NotetakerTabView extends StatelessWidget {
  const _NotetakerTabView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorName.white,
      body: Column(
        children: [
          const Expanded(
            flex: 5,
            child: AiMockupChat(),
          ),
          const Expanded(
            flex: 5,
            child: AiNotetakerActions(),
          ),
        ],
      ),
    );
  }
}
