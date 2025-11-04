part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent extends Equatable{
  const AuthEvent();

  @override
  List<Object?> get props => [];

  get email => null;

  get password => null;
}

///////////////////////////////////////////////////////////////////////////////

class AuthSignUpEvent extends AuthEvent {
  final String email;
  final String password;

  const AuthSignUpEvent(this.email, this.password);
}

///////////////////////////////////////////////////////////////////////////////

class AuthLoginEvent extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginEvent(this.email, this.password);
}
