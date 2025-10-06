import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../services/api_service.dart';

// Events
abstract class AppEvent extends Equatable {
  const AppEvent();

  @override
  List<Object?> get props => [];
}

class AppInitialized extends AppEvent {}

class AppCheckAuthStatus extends AppEvent {}

// States
abstract class AppState extends Equatable {
  const AppState();

  @override
  List<Object?> get props => [];
}

class AppInitial extends AppState {}

class AppLoading extends AppState {}

class AppAuthenticated extends AppState {
  final String token;
  final Map<String, dynamic> user;

  const AppAuthenticated({required this.token, required this.user});

  @override
  List<Object?> get props => [token, user];
}

class AppUnauthenticated extends AppState {}

class AppFailure extends AppState {
  final String message;

  const AppFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLoC
class AppBloc extends Bloc<AppEvent, AppState> {
  final ApiService _apiService;

  AppBloc({required ApiService apiService})
      : _apiService = apiService,
        super(AppInitial()) {
    on<AppInitialized>(_onAppInitialized);
    on<AppCheckAuthStatus>(_onAppCheckAuthStatus);
  }

  Future<void> _onAppInitialized(
    AppInitialized event,
    Emitter<AppState> emit,
  ) async {
    emit(AppLoading());
    await _checkAuthStatus(emit);
  }

  Future<void> _onAppCheckAuthStatus(
    AppCheckAuthStatus event,
    Emitter<AppState> emit,
  ) async {
    await _checkAuthStatus(emit);
  }

  Future<void> _checkAuthStatus(Emitter<AppState> emit) async {
    try {
      if (_apiService.isAuthenticated) {
        final token = _apiService.token;
        if (token != null) {
          // You might want to validate the token here
          emit(AppAuthenticated(
            token: token,
            user: {'email': 'user@example.com'},
          ));
        } else {
          emit(AppUnauthenticated());
        }
      } else {
        emit(AppUnauthenticated());
      }
    } catch (e) {
      emit(AppFailure(message: e.toString()));
    }
  }
}
