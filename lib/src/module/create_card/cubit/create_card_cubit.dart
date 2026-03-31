import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'create_card_cubit.freezed.dart'; 

part 'create_card_state.dart';

@injectable
class CreateCardCubit extends Cubit<CreateCardState> {
  CreateCardCubit() : super(const CreateCardState.initial());

  void saveCard() {
    // Logic lưu
  }
}