part of 'contact_cubit.dart';

@freezed
abstract class ContactState with _$ContactState {
  const factory ContactState.initial({
    @Default('') String searchQuery,
    @Default(false) bool isLoading,
    @Default(true) bool isEmpty,
  }) = _Initial;
}
