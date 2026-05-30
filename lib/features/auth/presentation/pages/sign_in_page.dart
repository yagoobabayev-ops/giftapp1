import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_providers.dart';

class SignInPage extends ConsumerWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Center(
        child: FilledButton(
          onPressed: () async {
            await ref.read(signInAnonymouslyProvider)();
            if (context.mounted) {
              Navigator.of(context).pop();
            }
          },
          child: const Text('Continue as guest'),
        ),
      ),
    );
  }
}
