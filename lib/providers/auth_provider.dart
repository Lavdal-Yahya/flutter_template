import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'shared_preferences_provider.dart';

// Auth State Model
class AuthState {
  final bool isAuthenticated;
  final String? token;
  final String? userId;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.isAuthenticated = false,
    this.token,
    this.userId,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    String? token,
    String? userId,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      token: token ?? this.token,
      userId: userId ?? this.userId,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

// Auth Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final SharedPreferences _prefs;
  static const String _tokenKey = 'auth_token';
  static const String _userIdKey = 'user_id';

  AuthNotifier(this._prefs) : super(const AuthState()) {
    _loadAuthState();
  }

  void _loadAuthState() {
    final token = _prefs.getString(_tokenKey);
    final userId = _prefs.getString(_userIdKey);
    
    if (token != null && userId != null) {
      state = state.copyWith(
        isAuthenticated: true,
        token: token,
        userId: userId,
      );
    }
  }

  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // TODO: Implement actual login logic here
      // This is a placeholder implementation
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock successful login
      const mockToken = 'mock_jwt_token';
      const mockUserId = 'mock_user_id';
      
      await _prefs.setString(_tokenKey, mockToken);
      await _prefs.setString(_userIdKey, mockUserId);
      
      state = state.copyWith(
        isAuthenticated: true,
        token: mockToken,
        userId: mockUserId,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> logout() async {
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_userIdKey);
    
    state = const AuthState();
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Auth Provider
final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return AuthNotifier(prefs);
});
