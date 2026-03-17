import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/model/user_model.dart';

part 'card_state.dart';
part 'card_cubit.freezed.dart';

class CardCubit extends Cubit<CardState> {
  CardCubit() : super(CardState.initial(UserModel.empty()));
  
}
