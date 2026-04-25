import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_event.freezed.dart';

@freezed
sealed class AuthEvent with _$AuthEvent{
  const factory AuthEvent.login({required String phone, required String password}) = _AuthLogin;
  const factory AuthEvent.register({required String name, required String surname, required String? gender, required DateTime? dateOfBirth, required String email, required String phone}) = _AuthRegister;
}
