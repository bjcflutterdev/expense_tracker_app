import 'package:expense_tracker_app/feautures/auth/presentation/login_page.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/password_provider.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_button.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_text.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupPage extends ConsumerStatefulWidget {
  const SignupPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignupPageState();
}

class _SignupPageState extends ConsumerState<SignupPage> {
  final _formkey = GlobalKey<FormState>();
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmpasswordCtrl = TextEditingController();
  bool acceptTerms = false;

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    confirmpasswordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final passwordvissible = ref.watch(passwordProvider);
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formkey,
          child: ListView(
            children: [
              Image.asset(
                'assets/images/expense.png',
                height: MediaQuery.of(context).size.height * 0.25,
                width: double.infinity,
              ),

              CustomText(text: 'Create Account!', fontsize: 20),
              CustomText(
                text: 'Start managing your money smarter today',
                fontsize: 15,
              ),

              SizedBox(height: 20),

              CustomTextFormField(
                controller: nameCtrl,
                labelText: 'Full Name',
                hintText: 'Enter your full name',
                prefixIcon: const Icon(Icons.person_outline),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              CustomTextFormField(
                controller: emailCtrl,
                labelText: 'Email Address',
                hintText: 'Enter your email',
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email_outlined),
                validator: (value) {
                  if (value == null ||
                      !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
                    return 'Enter a valid email address';
                  }
                  return null;
                },
              ),

              CustomTextFormField(
                controller: passwordCtrl,
                labelText: 'Password',
                hintText: 'Enter your password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  onPressed: () {
                    ref.read(passwordProvider.notifier).togglePassword();
                  },
                  icon: passwordvissible
                      ? Icon(Icons.visibility_off)
                      : Icon(Icons.visibility),
                ),
                abscureText: passwordvissible,

                validator: (value) {
                  if (value == null || value.length < 10) {
                    return 'Password must be at least 10 characters';
                  }
                  return null;
                },
              ),

              CustomTextFormField(
                controller: confirmpasswordCtrl,
                labelText: 'Confirm Password',
                hintText: 'Enter password again',
                prefixIcon: const Icon(Icons.lock_outline),
                abscureText: passwordvissible,
                suffixIcon: IconButton(
                  onPressed: () {
                    ref.read(passwordProvider.notifier).togglePassword();
                  },
                  icon: passwordvissible
                      ? Icon(Icons.visibility_off)
                      : Icon(Icons.visibility),
                ),
                validator: (value) {
                  if (value != passwordCtrl.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),

              CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                //contentPadding: EdgeInsets.zero,
                title: CustomText(text: ' I agree to the Terms and conditions'),
                value: acceptTerms,
                onChanged: (value) {
                  setState(() {
                    acceptTerms = value ?? false;
                  });
                },
              ),

              CustomButton(
                text: 'Create Account',
                icon: Icons.person_add_alt,
                onPressed: () {
                  if (_formkey.currentState!.validate()) {
                    if (!acceptTerms) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: CustomText(
                            text: 'Please accept Terms and conditions',
                          ),
                        ),
                      );
                      return;
                    }
                    debugPrint('Sign Up form is valid');
                  }
                },
              ),

              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => LoginPage()),
                    );
                  },
                  child: CustomText(
                    color: Colors.red,
                    text: 'Already have an account? Login',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
