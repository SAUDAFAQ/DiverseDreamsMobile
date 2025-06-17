import 'package:flutter/material.dart';

class EmailVerificationPopup extends StatelessWidget {
  final String email;
  final VoidCallback onClose;

  const EmailVerificationPopup({
    super.key,
    required this.email,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.email_outlined, size: 48, color: Colors.blue),
            const SizedBox(height: 16),
            Text(
              "Verification Email Sent",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              "Email not verified. A verification link has been sent to $email. Please verify to continue.",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onClose,
              child: const Text("Close"),
            ),
          ],
        ),
      ),
    );
  }
}
