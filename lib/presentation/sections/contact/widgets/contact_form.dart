import 'package:flutter/material.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/url_helper.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/portfolio_data.dart';
import '../../../widgets/common/app_button.dart';
import '../../../../core/theme/app_palette.dart';

/// Validated form that opens the visitor's mail client with a prefilled draft.
class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  bool _isSending = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSending = true);

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final message = _messageController.text.trim();

    final opened = await UrlHelper.sendEmail(
      to: PortfolioData.profile.email,
      subject: 'Portfolio inquiry from $name',
      body: '$message\n\n— $name ($email)',
    );

    if (!mounted) return;
    setState(() => _isSending = false);

    if (opened) _formKey.currentState?.reset();
    _showResult(opened);
  }

  void _showResult(bool success) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              success ? Icons.check_circle_rounded : Icons.error_rounded,
              color: success ? context.colors.success : context.colors.error,
            ),
            const SizedBox(width: AppSpacing.sm + 4),
            Expanded(
              child: Text(
                success
                    ? 'Your mail app is ready — just hit send!'
                    : 'Could not open your mail app. Please email me directly.',
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nameField = TextFormField(
      controller: _nameController,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.name],
      decoration: const InputDecoration(
        labelText: 'Your name',
        prefixIcon: Icon(Icons.person_outline_rounded),
      ),
      validator: (value) => Validators.required(value, field: 'Name'),
    );

    final emailField = TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.email],
      decoration: const InputDecoration(
        labelText: 'Your email',
        prefixIcon: Icon(Icons.alternate_email_rounded),
      ),
      validator: Validators.email,
    );

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Name + email side by side on wider screens.
            if (context.isMobile) ...[
              nameField,
              const SizedBox(height: AppSpacing.md),
              emailField,
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: nameField),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: emailField),
                ],
              ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _messageController,
              minLines: 6,
              maxLines: 10,
              keyboardType: TextInputType.multiline,
              decoration: const InputDecoration(
                labelText: 'Your message',
                alignLabelWithHint: true,
              ),
              validator: (value) => Validators.minLength(value, 10),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'Send message',
              icon: Icons.send_rounded,
              expand: true,
              isLoading: _isSending,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
