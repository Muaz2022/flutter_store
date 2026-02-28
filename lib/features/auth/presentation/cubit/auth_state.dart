part of 'auth_cubit.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthEmailSuccess extends AuthState {}

class AuthPhoneOtpSent extends AuthState {
  final String phone;
  final String countryCode;
  const AuthPhoneOtpSent({required this.phone, required this.countryCode});

  @override
  List<Object?> get props => [phone, countryCode];
}

class AuthSuccess extends AuthState {}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

class AuthOtpError extends AuthState {
  final String message;
  const AuthOtpError(this.message);

  @override
  List<Object?> get props => [message];
}
