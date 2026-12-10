import '../constants/app_strings.dart';

class LoginValidators {
  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _phonePattern = RegExp(r'^\+?[0-9]{7,15}$');

  static String? account(String? value) {
    final account = (value ?? '').trim();
    if (account.isEmpty) {
      return AppStrings.accountRequired;
    }

    if (account.contains('@')) {
      return _emailPattern.hasMatch(account) ? null : AppStrings.invalidAccount;
    }

    final phone = account.replaceAll(RegExp(r'[\s()-]'), '');
    return _phonePattern.hasMatch(phone) ? null : AppStrings.invalidAccount;
  }

  static String? password(String? value) {
    final password = value ?? '';
    if (password.isEmpty) {
      return AppStrings.passwordRequired;
    }
    if (password.length < 6) {
      return AppStrings.passwordTooShort;
    }
    return null;
  }
}
