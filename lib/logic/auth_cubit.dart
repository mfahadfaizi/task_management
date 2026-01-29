import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthState {
  final AuthStatus status;
  final String? error;
  AuthState({required this.status, this.error});
}

class AuthCubit extends Cubit<AuthState> {
  final ApiService _apiService;
  final StorageService _storageService;

  AuthCubit(this._apiService, this._storageService)
    : super(AuthState(status: AuthStatus.initial)) {
    checkAuth();
  }

  void checkAuth() {
    final token = _storageService.getToken();
    if (token != null) {
      emit(AuthState(status: AuthStatus.authenticated));
    } else {
      emit(AuthState(status: AuthStatus.unauthenticated));
    }
  }

  Future<void> login(String username, String password) async {
    emit(AuthState(status: AuthStatus.loading));
    final token = await _apiService.login(username, password);
    if (token != null) {
      _storageService.saveToken(token);
      emit(AuthState(status: AuthStatus.authenticated));
    } else {
      emit(AuthState(status: AuthStatus.error, error: 'Login Failed'));
    }
  }

  void logout() {
    _storageService.removeToken();
    emit(AuthState(status: AuthStatus.unauthenticated));
  }
}
