import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../services/api_service.dart';

// Events
abstract class BackendEvent extends Equatable {
  const BackendEvent();

  @override
  List<Object?> get props => [];
}

class BackendCheckConnection extends BackendEvent {}

// States
abstract class BackendState extends Equatable {
  const BackendState();

  @override
  List<Object?> get props => [];
}

class BackendInitial extends BackendState {}

class BackendChecking extends BackendState {}

@immutable
class BackendConnected extends BackendState {
  const BackendConnected(this.statusCode);

  final int statusCode;

  @override
  List<Object?> get props => [statusCode];
}

@immutable
class BackendDisconnected extends BackendState {
  const BackendDisconnected({this.error});

  final String? error;

  @override
  List<Object?> get props => [error];
}

@immutable
class BackendError extends BackendState {
  const BackendError(this.error);

  final String error;

  @override
  List<Object?> get props => [error];
}

// BLoC
class BackendBloc extends Bloc<BackendEvent, BackendState> {
  final ApiService _apiService;

  BackendBloc({required ApiService apiService})
      : _apiService = apiService,
        super(BackendInitial()) {
    on<BackendCheckConnection>(_onBackendCheckConnection);
  }

  Future<void> _onBackendCheckConnection(
    BackendCheckConnection event,
    Emitter<BackendState> emit,
  ) async {
    emit(BackendChecking());
    try {
      // Check if we can reach the backend at all
      final isConnected = await _apiService.checkBackendConnection();

      if (isConnected) {
        emit(const BackendConnected(200));
      } else {
        emit(const BackendDisconnected(
          error: 'Unable to connect to backend',
        ));
      }
    } catch (e) {
      emit(BackendError(e.toString()));
    }
  }
}
