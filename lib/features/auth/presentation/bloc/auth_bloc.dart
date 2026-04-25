import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:koton/features/auth/utils/validator.dart';
import 'package:nexo/packages/nexo_core/bloc/nexo_bloc.dart';

import 'auth_event.dart';
import 'auth_state.dart';

@injectable
class AuthBloc extends NexoBloc<AuthEvent, AuthState> {
  AuthBloc() : super(const AuthState.initial()) {
    on<AuthEvent>(_onEvent);
  }

  Future<void> _onEvent(AuthEvent event, Emitter<AuthState> emit) async {
    await event.when(
      login: (phone, password) =>
          _onLogin(emit: emit, phone: phone, password: password),
      register: (name, surname, gender, dayOfBirth, email, phone) => _onRegister(
        emit: emit,
        name: name,
        surname: surname,
        gender: gender,
        email: email,
        dayOfBirth: dayOfBirth,
        phone: phone,
      ),
    );
  }

  Future<void> _onLogin({
    required Emitter<AuthState> emit,
    required String phone,
    required String password,
  }) async {
    emit(AuthState.loading());
    final phoneError = Validator.validatePhone(phone);
    final passwordError = Validator.validatePassword(password);

    if (phoneError != null || passwordError != null) {
      emit(
        AuthState.error(phoneError: phoneError, passwordError: passwordError),
      );
    }
  }

  Future<void> _onRegister({
    required Emitter<AuthState> emit,
    required String name,
    required String surname,
    required String? gender,
    required String email,
    required DateTime? dayOfBirth,
    required String phone,
  }) async {
    emit(AuthState.loading());
    final nameError = Validator.validateName(name);
    final surnameError = Validator.validateSurname(surname);
    final genderError = Validator.validateGender(gender);
    final emailError = Validator.validateEmail(email);
    final dayOfBirthError = Validator.validateDate(dayOfBirth);
    final phoneError = Validator.validatePhone(phone);

    final hasError = [
      nameError,
      surnameError,
      genderError,
      emailError,
      dayOfBirthError,
      phoneError,
    ].any((error) => error != null);

    if (hasError) {
      emit(
        AuthState.error(
          nameError: nameError,
          surnameError: surnameError,
          genderError: genderError,
          dateOfBirthError: dayOfBirthError,
          emailError: emailError,
          phoneError: phoneError,
        ),
      );
      return;
    }
  }
}
