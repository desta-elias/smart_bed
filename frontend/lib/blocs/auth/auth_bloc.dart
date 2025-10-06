import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../services/api_service.dart';

// Events
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginRequested({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class AuthRegisterRequested extends AuthEvent {
  final String username;
  final String email;
  final String password;

  const AuthRegisterRequested({
    required this.username,
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [username, email, password];
}

class AuthLogoutRequested extends AuthEvent {}

class AuthCheckStatus extends AuthEvent {}

// States
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final String token;
  final Map<String, dynamic> user;

  const AuthAuthenticated({required this.token, required this.user});

  @override
  List<Object?> get props => [token, user];

  // Helper method to get username
  String get username {
    return user['username'] ?? user['name'] ?? user['email'] ?? 'User';
  }

  // Helper method to get email
  String get email {
    return user['email'] ?? 'No email';
  }
}

class AuthUnauthenticated extends AuthState {}

class AuthFailure extends AuthState {
  final String message;

  const AuthFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLoC
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final ApiService _apiService;

  AuthBloc({required ApiService apiService})
      : _apiService = apiService,
        super(AuthInitial()) {
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthCheckStatus>(_onCheckStatus);
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final response = await _apiService.login(event.email, event.password);
      final token = response['accessToken'] ?? response['access_token'];

      if (token != null) {
        // Parse user info from token or response
        final user = response['user'] ?? response;

        // Use the username from backend response, don't extract from email
        if (user['username'] == null && user['name'] == null) {
          // Only fallback to email if backend doesn't provide username
          final email = user['email'] ?? event.email;
          user['username'] = email.split('@')[0];
        }

        print('🎉 Login successful for user: ${user['username']}');
        emit(AuthAuthenticated(token: token, user: user));
      } else {
        emit(const AuthFailure(message: 'Invalid response from server'));
      }
    } catch (e) {
      emit(AuthFailure(message: e.toString()));
    }
  }

  Future<void> _onRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final response = await _apiService.register(
          event.username, event.email, event.password);

      // Use the username that the user actually typed in the form
      String username = event.username; // Use the actual username from form

      // Only fallback to response username if form username is empty
      if (username.isEmpty &&
          response['user'] != null &&
          response['user']['username'] != null) {
        username = response['user']['username'];
      } else if (username.isEmpty && response['username'] != null) {
        username = response['username'];
      }

      emit(
          AuthUnauthenticated()); // Registration successful, user needs to login
    } catch (e) {
      emit(AuthFailure(message: e.toString()));
    }
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _apiService.logout();
    emit(AuthUnauthenticated());
  }

  Future<void> _onCheckStatus(
    AuthCheckStatus event,
    Emitter<AuthState> emit,
  ) async {
    if (_apiService.isAuthenticated) {
      final token = _apiService.token;
      if (token != null) {
        // You might want to validate the token here
        // For now, create a basic user object
        const email =
            'user@example.com'; // This should come from token or storage
        final username = email.split('@')[0];
        emit(AuthAuthenticated(token: token, user: {
          'email': email,
          'username': username,
        }));
      } else {
        emit(AuthUnauthenticated());
      }
    } else {
      emit(AuthUnauthenticated());
    }
  }

  // Helper method to get current username
  String getCurrentUsername() {
    if (state is AuthAuthenticated) {
      return (state as AuthAuthenticated).username;
    }
    return 'User';
  }
}
