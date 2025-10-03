class PassParams {
  final String? email;
  final num? verify_code;
  final String? new_password;
  final String? new_password_confirmation;

  PassParams({
    this.verify_code,
    this.new_password,
    this.new_password_confirmation,
    this.email,
  });
  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "verify_code": verify_code,
      "new_password": new_password,
      "new_password_confirmation": new_password_confirmation,
    };
  }
}
