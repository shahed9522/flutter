import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterUsername({
  required WidgetRef ref,
  String? initialText,
}) =>
    use(
      _RegisterUsernameHook(
        ref: ref,
        initialText: initialText,
      ),
    );

class _RegisterUsernameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String? initialText;

  const _RegisterUsernameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  _RegisterUsernameHookState createState() => _RegisterUsernameHookState();
}

class _RegisterUsernameHookState extends HookState<TextEditingController, _RegisterUsernameHook> {
  late final TextEditingController textEditingController;

  @override
  void initHook() {
    super.initHook();

    textEditingController = TextEditingController(
      text: hook.initialText,
    );

    textEditingController.addListener(
      _listener,
    );
  }

  @override
  TextEditingController build(
    BuildContext context,
  ) {
    return textEditingController;
  }

  @override
  void dispose() {
    textEditingController.removeListener(
      _listener,
    );

    textEditingController.dispose();

    super.dispose();
  }

  void _listener() {
    final registerController = hook.ref.read(
      registerControllerProvider.notifier,
    );
    registerController.updateUsername(
      value: textEditingController.text,
    );
  }
}
