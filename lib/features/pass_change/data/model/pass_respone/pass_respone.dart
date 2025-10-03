import 'data.dart';

class PassRespone {
  Data? data;
  String? message;
  List<dynamic>? error;
  int? status;

  PassRespone({this.data, this.message, this.error, this.status});

  factory PassRespone.fromJson(Map<String, dynamic> json) => PassRespone(
    data:
        json['data'] == null
            ? null
            : Data.fromJson(json['data'] as Map<String, dynamic>),
    message: json['message'] as String?,
    error: json['error'] as List<dynamic>?,
    status: json['status'] as int?,
  );

  Map<String, dynamic> toJson() => {
    'data': data?.toJson(),
    'message': message,
    'error': error,
    'status': status,
  };
}
