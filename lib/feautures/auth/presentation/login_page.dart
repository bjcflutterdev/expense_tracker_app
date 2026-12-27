import 'package:expense_tracker_app/feautures/auth/presentation/forgot_page.dart';
import 'package:expense_tracker_app/feautures/auth/presentation/signup_page.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/password_provider.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_button.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_text.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_text_form_field.dart';
import 'package:expense_tracker_app/feautures/navigation/presentations/navbar_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formkey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  @override
  void dispose() {
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final passwordVisible = ref.watch(passwordProvider);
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
              CustomText(text: 'Welcome Back!', fontsize: 20),
              CustomText(
                text: 'sign in to continue tracking your income and Expenses.',
                fontsize: 15,
              ),

              SizedBox(height: 20),

              CustomText(text: 'Email Address'),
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
                    return 'Please enter a valid email address';
                  }

                  return null;
                },
              ),

              CustomText(text: 'password'),

              CustomTextFormField(
                abscureText: passwordVisible,
                controller: passwordCtrl,
                hintText: 'Enter your password',
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                  onPressed: () {
                    ref.read(passwordProvider.notifier).togglePassword();
                  },
                  icon: passwordVisible
                      ? Icon(Icons.visibility_off_sharp)
                      : Icon(Icons.visibility),
                ),
                keyboardType: TextInputType.visiblePassword,
                validator: (p0) {
                  if (p0 == null || p0.trim().isEmpty) {
                    return 'Password is required';
                  }

                  if (p0.length < 10) {
                    return 'Password must be at Least 10 characters Long';
                  }
                  return null;
                },
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ForgotPasswordPage()),
                    );
                  },
                  child: CustomText(text: 'Forgot Password?'),
                ),
              ),

              CustomButton(
                text: 'Login',
                onPressed: () {
                  if (_formkey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: CustomText(text: 'Login successfully')),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => NavbarPage()),
                    );
                  }
                },
              ),

              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account?"),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => SignupPage()),
                      );
                    },
                    child: Text(
                      'Sign up',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
