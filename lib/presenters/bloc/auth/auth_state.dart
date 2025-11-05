part of 'auth_bloc.dart';

@immutable
sealed class AuthState extends Equatable {
  const AuthState();

  @override
  
  List<Object?> get props => [];
}

final class AuthInitial extends AuthState {}

final class AuthLoadingState extends AuthInitial {}

final class AuthSuccessState extends AuthInitial {
  final String message;
   AuthSuccessState(this.message);

  @override
  List<Object?> get props => [message];
}

final class AuthFailureState extends AuthInitial {
  final String error;
   AuthFailureState(this.error);

  @override
  List<Object?> get props => [error];
}
