import 'package:flutter/foundation.dart' show immutable, kDebugMode;

@immutable
class LoginUiState {
  final String email;
  final String password;

  const LoginUiState({
    required this.email,
    required this.password,
  });

  const LoginUiState.defaultObject()
      : this(
          email: kDebugMode ? 'admin@gmail.com' : '',
          password: kDebugMode ? '123' : '',
        );

  LoginUiState copyWith({
    String? email,
    String? password,
  }) =>
      LoginUiState(
        email: email ?? this.email,
        password: password ?? this.password,
      );
}
