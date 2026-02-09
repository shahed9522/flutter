import 'package:first_app/app/core/values/app_dimensions.dart';
import 'package:first_app/app/features/register/presentation/routing/register_routing.dart';
import 'package:first_app/app/global_widgets/app_button_widget.dart';
import 'package:first_app/app/global_widgets/app_icon_widget.dart';
import 'package:first_app/app/global_widgets/app_text_field_widget.dart';
import 'package:first_app/app/global_widgets/app_text_widget.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'hooks/register_email_hook.dart';
import 'hooks/register_password_hook.dart';
import 'hooks/register_username_hook.dart';
import 'providers/register_controller_provider.dart';

// import 'package:to_end_20/app/core/extensions/context_extensions.dart';
// import 'package:to_end_20/app/core/themes/app_themes.dart';
// import 'package:to_end_20/app/core/themes/providers/app_themes_provider.dart';
// import 'package:to_end_20/l10n/app_localization.dart';
// import 'package:to_end_20/l10n/localizations/app_localizations.dart';
// import 'package:to_end_20/l10n/providers/app_localization_provider.dart';

class RegisterPage extends HookConsumerWidget {
  const RegisterPage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    print(
      'RegisterPage build',
    );

    // 01- Build after any state change
    // final state = ref.watch(
    //   registerControllerProvider,
    // );
    //
    // print(
    //   'RegisterPage build after any state change',
    // );

    // 02- Build on specific change
    // final state = ref.watch(
    //   registerControllerProvider.select(
    //     (value) => value.username,
    //   ),
    // );

    // print(
    //   'RegisterPage build after username change',
    // );

    final usernameTextEditingController = useRegisterUsername(
      ref: ref,
      initialText: kDebugMode ? 'Admin' : '',
    );
    final emailTextEditingController = useRegisterEmail(
      ref: ref,
      initialText: kDebugMode ? 'admin@gmail.com' : '',
    );
    final passwordTextEditingController = useRegisterPassword(
      ref: ref,
      initialText: kDebugMode ? '123' : '',
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          // context.localizations.register,
          'Register',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(
          AppDimensions.paddingOrMargin16,
        ),
        child: Column(
          children: [
            // Username
            AppTextFieldWidget(
              textEditingController: usernameTextEditingController,
            ),

            // Space
            Gap(
              AppDimensions.paddingOrMargin10,
            ),

            // Email
            AppTextFieldWidget(
              textEditingController: emailTextEditingController,
            ),

            // Space
            Gap(
              AppDimensions.paddingOrMargin10,
            ),

            // Password
            HookBuilder(
              builder: (
                BuildContext context,
              ) {
                final isPasswordShownState = useState<bool>(
                  false,
                );

                return AppTextFieldWidget(
                  textEditingController: passwordTextEditingController,
                  obscureText: !isPasswordShownState.value,
                  inputDecoration: InputDecoration(
                    filled: true,
                    suffixIcon: AppIconWidget(
                      iconData: !isPasswordShownState.value ? Icons.visibility_rounded : Icons.visibility_off_rounded,
                      onTap: () {
                        isPasswordShownState.value = !isPasswordShownState.value;
                      },
                    ),
                  ),
                );
              },
            ),

            // Space
            Gap(
              AppDimensions.paddingOrMargin10,
            ),

            // Register
            AppButtonWidget(
              text: 'Register',
              onPressed: () async {
                final registerController = ref.read(
                  registerControllerProvider.notifier,
                );
                registerController.register(
                  onSuccess: () {
                    context.registerToLogin();
                  },
                  onError: (
                    String message,
                  ) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(
                      SnackBar(
                        content: AppTextWidget(
                          text: message,
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            // Space
            Gap(
              AppDimensions.paddingOrMargin10,
            ),
          ],
        ),
      ),
    );
  }
}
