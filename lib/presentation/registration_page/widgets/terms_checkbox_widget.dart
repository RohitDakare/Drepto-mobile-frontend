import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:sizer/sizer.dart';

/// Terms and conditions checkbox widget
/// Includes links to Terms of Service and Privacy Policy
class TermsCheckboxWidget extends StatelessWidget {
  final bool isChecked;
  final Function(bool?) onChanged;

  const TermsCheckboxWidget({
    super.key,
    required this.isChecked,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 6.w,
          height: 6.w,
          child: Checkbox(
            value: isChecked,
            onChanged: onChanged,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
        SizedBox(width: 2.w),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              children: [
                const TextSpan(text: 'I agree to the '),
                TextSpan(
                  text: 'Terms of Service',
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      _showTermsDialog(context, 'Terms of Service');
                    },
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      _showTermsDialog(context, 'Privacy Policy');
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showTermsDialog(BuildContext context, String title) {
    final theme = Theme.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title == 'Terms of Service'
                    ? 'By using Drepto Healthcare App, you agree to:\n\n'
                        '• Provide accurate health information\n'
                        '• Use the platform responsibly\n'
                        '• Respect healthcare professionals\n'
                        '• Maintain confidentiality of medical records\n'
                        '• Follow appointment scheduling guidelines\n\n'
                        'Healthcare professionals agree to:\n\n'
                        '• Maintain professional standards\n'
                        '• Protect patient privacy\n'
                        '• Provide accurate medical information\n'
                        '• Follow HIPAA compliance guidelines'
                    : 'Drepto Healthcare App is committed to protecting your privacy:\n\n'
                        '• We collect only necessary health information\n'
                        '• Your data is encrypted and secure\n'
                        '• We comply with HIPAA regulations\n'
                        '• Medical records are confidential\n'
                        '• We never share data without consent\n'
                        '• You can request data deletion anytime\n\n'
                        'For healthcare professionals:\n\n'
                        '• Professional credentials are verified\n'
                        '• Patient data access is logged\n'
                        '• Compliance monitoring is active',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
