import '../../../features/auth/presentation/utils/auth_validators.dart';

class ValidationService {
  static String? nameValidation(String? value) => AuthValidators.username(value);

  static String? passwordValidation(String? value) => AuthValidators.password(value);
  static String? commentValidation(String? value) => AuthValidators.comment(value);
  static String? cashierCodeValidation(String? value) => AuthValidators.cashierCode(value);
}
