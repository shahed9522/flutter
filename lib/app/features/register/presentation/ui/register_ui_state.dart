import 'package:flutter/foundation.dart' show immutable, kDebugMode;

@immutable
class RegisterUiState {
  final String username;
  final String email;
  final String password;

  const RegisterUiState({
    required this.username,
    required this.email,
    required this.password,
  });

  const RegisterUiState.defaultObject()
      : this(
          username: kDebugMode ? 'Admin' : '',
          email: kDebugMode ? 'admin@gmail.com' : '',
          password: kDebugMode ? '123' : '',
        );

  RegisterUiState copyWith({
    String? username,
    String? email,
    String? password,
  }) =>
      RegisterUiState(
        username: username ?? this.username,
        email: email ?? this.email,
        password: password ?? this.password,
      );
}
