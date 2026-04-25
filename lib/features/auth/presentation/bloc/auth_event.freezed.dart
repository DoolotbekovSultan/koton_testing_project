// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthEvent {

 String get phone;
/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthEventCopyWith<AuthEvent> get copyWith => _$AuthEventCopyWithImpl<AuthEvent>(this as AuthEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode => Object.hash(runtimeType,phone);

@override
String toString() {
  return 'AuthEvent(phone: $phone)';
}


}

/// @nodoc
abstract mixin class $AuthEventCopyWith<$Res>  {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) _then) = _$AuthEventCopyWithImpl;
@useResult
$Res call({
 String phone
});




}
/// @nodoc
class _$AuthEventCopyWithImpl<$Res>
    implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._self, this._then);

  final AuthEvent _self;
  final $Res Function(AuthEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phone = null,}) {
  return _then(_self.copyWith(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AuthLogin value)?  login,TResult Function( _AuthRegister value)?  register,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthLogin() when login != null:
return login(_that);case _AuthRegister() when register != null:
return register(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AuthLogin value)  login,required TResult Function( _AuthRegister value)  register,}){
final _that = this;
switch (_that) {
case _AuthLogin():
return login(_that);case _AuthRegister():
return register(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AuthLogin value)?  login,TResult? Function( _AuthRegister value)?  register,}){
final _that = this;
switch (_that) {
case _AuthLogin() when login != null:
return login(_that);case _AuthRegister() when register != null:
return register(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String phone,  String password)?  login,TResult Function( String name,  String surname,  String? gender,  DateTime? dateOfBirth,  String email,  String phone)?  register,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthLogin() when login != null:
return login(_that.phone,_that.password);case _AuthRegister() when register != null:
return register(_that.name,_that.surname,_that.gender,_that.dateOfBirth,_that.email,_that.phone);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String phone,  String password)  login,required TResult Function( String name,  String surname,  String? gender,  DateTime? dateOfBirth,  String email,  String phone)  register,}) {final _that = this;
switch (_that) {
case _AuthLogin():
return login(_that.phone,_that.password);case _AuthRegister():
return register(_that.name,_that.surname,_that.gender,_that.dateOfBirth,_that.email,_that.phone);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String phone,  String password)?  login,TResult? Function( String name,  String surname,  String? gender,  DateTime? dateOfBirth,  String email,  String phone)?  register,}) {final _that = this;
switch (_that) {
case _AuthLogin() when login != null:
return login(_that.phone,_that.password);case _AuthRegister() when register != null:
return register(_that.name,_that.surname,_that.gender,_that.dateOfBirth,_that.email,_that.phone);case _:
  return null;

}
}

}

/// @nodoc


class _AuthLogin implements AuthEvent {
  const _AuthLogin({required this.phone, required this.password});
  

@override final  String phone;
 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthLoginCopyWith<_AuthLogin> get copyWith => __$AuthLoginCopyWithImpl<_AuthLogin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthLogin&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,phone,password);

@override
String toString() {
  return 'AuthEvent.login(phone: $phone, password: $password)';
}


}

/// @nodoc
abstract mixin class _$AuthLoginCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$AuthLoginCopyWith(_AuthLogin value, $Res Function(_AuthLogin) _then) = __$AuthLoginCopyWithImpl;
@override @useResult
$Res call({
 String phone, String password
});




}
/// @nodoc
class __$AuthLoginCopyWithImpl<$Res>
    implements _$AuthLoginCopyWith<$Res> {
  __$AuthLoginCopyWithImpl(this._self, this._then);

  final _AuthLogin _self;
  final $Res Function(_AuthLogin) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? password = null,}) {
  return _then(_AuthLogin(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AuthRegister implements AuthEvent {
  const _AuthRegister({required this.name, required this.surname, required this.gender, required this.dateOfBirth, required this.email, required this.phone});
  

 final  String name;
 final  String surname;
 final  String? gender;
 final  DateTime? dateOfBirth;
 final  String email;
@override final  String phone;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthRegisterCopyWith<_AuthRegister> get copyWith => __$AuthRegisterCopyWithImpl<_AuthRegister>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthRegister&&(identical(other.name, name) || other.name == name)&&(identical(other.surname, surname) || other.surname == surname)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode => Object.hash(runtimeType,name,surname,gender,dateOfBirth,email,phone);

@override
String toString() {
  return 'AuthEvent.register(name: $name, surname: $surname, gender: $gender, dateOfBirth: $dateOfBirth, email: $email, phone: $phone)';
}


}

/// @nodoc
abstract mixin class _$AuthRegisterCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$AuthRegisterCopyWith(_AuthRegister value, $Res Function(_AuthRegister) _then) = __$AuthRegisterCopyWithImpl;
@override @useResult
$Res call({
 String name, String surname, String? gender, DateTime? dateOfBirth, String email, String phone
});




}
/// @nodoc
class __$AuthRegisterCopyWithImpl<$Res>
    implements _$AuthRegisterCopyWith<$Res> {
  __$AuthRegisterCopyWithImpl(this._self, this._then);

  final _AuthRegister _self;
  final $Res Function(_AuthRegister) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? surname = null,Object? gender = freezed,Object? dateOfBirth = freezed,Object? email = null,Object? phone = null,}) {
  return _then(_AuthRegister(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,surname: null == surname ? _self.surname : surname // ignore: cast_nullable_to_non_nullable
as String,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as DateTime?,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
