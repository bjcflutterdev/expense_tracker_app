import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_button.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final emailCtrl = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Forgot Password')),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            SizedBox(height: 40),

            Icon(
              Icons.lock_reset,
              size: 90,
              color: Theme.of(context).colorScheme.primary,
            ),

            SizedBox(height: 25),

            Text(
              'Forgot Password?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 12),

            Text(
              'Enter your registered email address. '
              'We will send you a password reset link.',
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 35),

            Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Email Address'),

                  SizedBox(height: 10),

                  CustomTextFormField(
                    controller: emailCtrl,
                    hintText: 'Enter your email address',
                    prefixIcon: Icon(Icons.email),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Email is required';
                      }

                      if (!RegExp(r'^[\w.-]+@([\w-]+\.)+[\w-]{2,}$')
                          .hasMatch(value.trim())) {
                        return 'Enter a valid email';
                      }

                      return null;
                    },
                  ),

                  SizedBox(height: 25),

                  CustomButton(
                    text: 'Reset Password',
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        // Connect Firebase password reset here.
                      }
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Back to Login'),
            ),
          ],
        ),
      ),
    );
  }
}
