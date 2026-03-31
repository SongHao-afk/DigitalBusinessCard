import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'personal_details_state.dart';
part 'personal_details_cubit.freezed.dart';

class PersonalDetailsCubit extends Cubit<PersonalDetailsState> {
  PersonalDetailsCubit() : super(const PersonalDetailsState.initial());

  void updateFullName(String value) => emit(state.copyWith(fullName: value));
  void updateJobTitle(String value) => emit(state.copyWith(jobTitle: value));
  void updateDepartment(String value) =>
      emit(state.copyWith(department: value));
  void updateCompany(String value) => emit(state.copyWith(company: value));
  void updateHeadline(String value) => emit(state.copyWith(headline: value));
  void updateAccreditations(String value) =>
      emit(state.copyWith(accreditations: value));
}
