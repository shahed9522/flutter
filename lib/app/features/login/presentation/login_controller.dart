import 'package:first_app/app/core/storage/app_storage.dart';
import 'package:first_app/app/core/storage/app_storage_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/login_ui_state.dart';

class LoginController extends Notifier<LoginUiState> {
  @override
  LoginUiState build() {
    ///region Lifecycle
    ///endregion Lifecycle

    return const LoginUiState.defaultObject();
  }

  ///region Lifecycle
  ///endregion Lifecycle

  ///region Events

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

  Future<void> login({
    required void Function() onSuccess,
    required void Function(
      String message,
    ) onError,
  }) async {
    if (state.email != 'admin@gmail.com' || state.password != '123') {
      onError(
        'Incorrect email or password',
      );

      return;
    }

    final appStorage = ref.read(
      appStorageProvider,
    );
    await appStorage.write(
      key: AppStorageKeys.isLoggedIn,
      value: true,
    );
    await appStorage.write(
      key: AppStorageKeys.email,
      value: state.email,
    );

    onSuccess();
  }

  ///endregion Events

  ///region Private Functions
  ///endregion Private Functions
}
