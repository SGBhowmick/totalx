import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<CheckAuthStatusEvent>((event, emit) async {
      await Future.delayed(const Duration(seconds: 1));
      emit(AuthUnauthenticated());
    });

    on<LoggedInEvent>((event, emit) {
      emit(AuthAuthenticated(event.token));
    });

    on<LogoutEvent>((event, emit) {
      emit(AuthUnauthenticated());
    });
  }
}
