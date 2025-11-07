part of 'auth_bloc.dart';

@immutable
sealed class AuthState extends Equatable {
  const AuthState();

  @override
  
  List<Object?> get props => [];
}

final class AuthInitial extends AuthState {}

final class AuthLoadingState extends AuthState {}

final class AuthSuccessState extends AuthState {
  final String message;
   const AuthSuccessState(this.message);

  @override
  List<Object?> get props => [message];
}

final class AuthFailureState extends AuthState {
  final String error;
   const AuthFailureState(this.error);

  @override
  List<Object?> get props => [error];
}

class AuthLoggedOutState extends AuthState {}

