import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/register_ui_state.dart';

class RegisterController extends Notifier<RegisterUiState> {
  @override
  RegisterUiState build() {
    ///region Lifecycle
    ///endregion Lifecycle

    return const RegisterUiState.defaultObject();
  }

  ///region Lifecycle
  ///endregion Lifecycle

  ///region Events

  void updateUsername({
    required String value,
  }) {
    if (value == state.username) {
      return;
    }

    state = state.copyWith(
      username: value,
    );
  }

  void updateEmail({
    required String value,
  }) {
    if (value == state.email) {
      return;
    }

    state = state.copyWith(
      email: value,
    );
  }

  void updatePassword({
    required String value,
  }) {
    if (value == state.password) {
      return;
    }

    state = state.copyWith(
      password: value,
    );
  }

  Future<void> register({
    required void Function() onSuccess,
    required void Function(
      String message,
    ) onError,
  }) async {
    if (state.username.isEmpty || state.email.isEmpty || state.password.isEmpty) {
      onError(
        'Please fill all information',
      );

      return;
    }

    onSuccess();
  }

  ///endregion Events

  ///region Private Functions
  ///endregion Private Functions
}
