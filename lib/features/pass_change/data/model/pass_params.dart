class PassParams {
  final String? email;
  final num? verifyCode;
  final String? newPassword;
  final String? newPasswordConfirmation;

  PassParams({
    this.verifyCode,
    this.newPassword,
    this.newPasswordConfirmation,
    this.email,
  });

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      // keep server-expected keys in snake_case while using camelCase fields
      "verify_code": verifyCode,
      "new_password": newPassword,
      "new_password_confirmation": newPasswordConfirmation,
    };
  }
}
