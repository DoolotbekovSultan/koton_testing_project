import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.initial() = _AuthInitial;

  const factory AuthState.loading() = _AuthLoading;

  const factory AuthState.error({
    String? commonLogInError,
    String? nameError,
    String? surnameError,
    String? genderError,
    String? emailError,
    String? dateOfBirthError,
    String? phoneError,
    String? passwordError,
  }) = _AuthError;
}
