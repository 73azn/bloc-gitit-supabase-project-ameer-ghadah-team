part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];

  get email => null;

  get password => null;
}

///////////////////////////////////////////////////////////////////////////////

class AuthSignUpEvent extends AuthEvent {
  @override
  final String email;
  @override
  final String password;
  final String fullName;

  const AuthSignUpEvent(this.email, this.password, this.fullName);
}

///////////////////////////////////////////////////////////////////////////////

class AuthLoginEvent extends AuthEvent {
  @override
  final String email;
  @override
  final String password;

  const AuthLoginEvent(this.email, this.password);
}

class AuthLogoutEvent extends AuthEvent {}
