part of 'personal_details_cubit.dart';

@freezed
abstract class PersonalDetailsState with _$PersonalDetailsState {
  const factory PersonalDetailsState.initial({
    @Default('') String fullName,
    @Default('') String jobTitle,
    @Default('') String department,
    @Default('') String company,
    @Default('') String headline,
    @Default('') String accreditations,
  }) = _Initial;
}
