import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../validation/login_validators.dart';
import '../widgets/facebook_mark.dart';
import '../widgets/login_field.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _hidePassword = true;

  void _submit() {
    if (_formKey.currentState?.validate() != true) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const FacebookHomeScreen()),
    );
  }

  void _showDemoMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(28, 36, 28, 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const FacebookMark(size: 78),
                    const SizedBox(height: 34),
                    LoginField(
                      label: AppStrings.accountLabel,
                      keyboardType: TextInputType.emailAddress,
                      validator: LoginValidators.account,
                    ),
                    const SizedBox(height: 12),
                    LoginField(
                      label: AppStrings.passwordLabel,
                      obscureText: _hidePassword,
                      validator: LoginValidators.password,
                      onFieldSubmitted: (_) => _submit(),
                      suffix: IconButton(
                        tooltip: _hidePassword
                            ? AppStrings.showPassword
                            : AppStrings.hidePassword,
                        onPressed: () {
                          setState(() => _hidePassword = !_hidePassword);
                        },
                        icon: Icon(
                          _hidePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.hint,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.facebookBlue,
                          foregroundColor: AppColors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          AppStrings.login,
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () =>
                          _showDemoMessage(AppStrings.forgotPasswordMessage),
                      child: const Text(
                        AppStrings.forgotPassword,
                        style: TextStyle(color: AppColors.facebookBlue),
                      ),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: () =>
                          _showDemoMessage(AppStrings.createAccountMessage),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 48),
                        foregroundColor: AppColors.facebookBlue,
                        side: const BorderSide(color: AppColors.facebookBlue),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(AppStrings.createAccount),
                    ),
                    const SizedBox(height: 38),
                    const Text(
                      AppStrings.meta,
                      style: TextStyle(
                        color: AppColors.facebookBlue,
                        fontSize: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
