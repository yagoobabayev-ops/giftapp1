import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/routing/app_router.dart';
import '../providers/gift_providers.dart';

class GiftFormPage extends ConsumerStatefulWidget {
  const GiftFormPage({super.key});

  @override
  ConsumerState<GiftFormPage> createState() => _GiftFormPageState();
}

class _GiftFormPageState extends ConsumerState<GiftFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _recipientController = TextEditingController();
  final _occasionController = TextEditingController();
  final _budgetController = TextEditingController();

  @override
  void dispose() {
    _recipientController.dispose();
    _occasionController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final generationState = ref.watch(giftGenerationProvider);
    final isLoading = generationState.isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Gift Form')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _recipientController,
              decoration: const InputDecoration(labelText: 'Recipient'),
              validator: _required,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _occasionController,
              decoration: const InputDecoration(labelText: 'Occasion'),
              validator: _required,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _budgetController,
              decoration: const InputDecoration(labelText: 'Budget'),
              validator: _required,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: isLoading ? null : _submit,
              child: Text(isLoading ? 'Generating...' : 'Generate results'),
            ),
            if (generationState.hasError) ...[
              const SizedBox(height: 16),
              Text(
                generationState.error.toString(),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Required';
    }

    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    await ref.read(giftGenerationProvider.notifier).generate(
          recipient: _recipientController.text.trim(),
          occasion: _occasionController.text.trim(),
          budget: _budgetController.text.trim(),
        );

    final state = ref.read(giftGenerationProvider);
    if (!mounted || state.hasError) {
      return;
    }

    Navigator.of(context).pushNamed(AppRoutes.results);
  }
}
