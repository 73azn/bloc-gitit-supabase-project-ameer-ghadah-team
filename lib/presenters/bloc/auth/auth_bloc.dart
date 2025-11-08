import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:task_management/common/widgets/loading.dart';
import 'package:task_management/presenters/supabase/auth_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService authService;
  AuthBloc(this.authService) : super(AuthInitial()) {
    on<AuthSignUpEvent>(_onSignup);
    on<AuthLoginEvent>(_onLogin);
    on<AuthLogoutEvent>(_onLogout);
  }

  Future<void> _onSignup(AuthSignUpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    final success = await authService.signup(
      email: event.email,
      password: event.password,
      fullName: event.fullName,
    );
    if (success) {
      emit(AuthSuccessState('Sign up successful!'));
    } else {
      emit(AuthFailureState('Failed to sign up'));
    }
  }

  Future<void> _onLogin(AuthLoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    final success = await authService.login(
      email: event.email,
      password: event.password,
    );
    if (success) {
      emit(AuthSuccessState('Login successful!'));
    } else {
      emit(AuthFailureState('Invalid email or password'));
    }
  }

  Future<void> _onLogout(AuthLogoutEvent event, Emitter<AuthState> emit) async {
    await authService.logout();
    emit(AuthLoggedOutState());
  }
}
