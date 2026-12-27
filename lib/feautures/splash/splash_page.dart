import 'package:expense_tracker_app/feautures/auth/presentation/login_page.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginPage()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/expense.png',
              fit: BoxFit.contain,
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.25,
            ),
            const SizedBox(height: 15),
            CustomText(text: 'Expense Tracker'),

            const SizedBox(height: 15),

            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
