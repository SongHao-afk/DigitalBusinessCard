part of 'card_cubit.dart';

@freezed
abstract class CardState with _$CardState {
  const factory CardState.initial(UserModel user) = _Initial;
}
