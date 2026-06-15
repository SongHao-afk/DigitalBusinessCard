import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'contact_cubit.freezed.dart';
part 'contact_state.dart';

@injectable
class ContactCubit extends Cubit<ContactState> {
  ContactCubit() : super(const ContactState.initial());

  void updateSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }
}
