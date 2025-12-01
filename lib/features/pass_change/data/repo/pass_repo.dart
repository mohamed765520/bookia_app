import 'package:bookia/core/services/api_endpoint.dart';
import 'package:bookia/core/services/app_logger.dart';
import 'package:bookia/core/services/dio_provider.dart';
import 'package:bookia/features/pass_change/data/model/pass_params.dart';
import 'package:bookia/features/pass_change/data/model/pass_respone/pass_respone.dart';

class PassRepo {
  static Future<PassRespone?> forgotPassword({
    required PassParams params,
  }) async {
    try {
      var response = await DioProvider.post(
        ApiEndpoints.forgotPassword,
        data: params.toJson(),
      );
      if (response.statusCode == 200) {
        return PassRespone.fromJson(response.data);
      } else {
        return null;
      }
    } on Exception catch (e, st) {
      appLogger.e('forgotPassword failed', e, st);
      return null;
    }
  }

  static Future<PassRespone?> checkforgetpassword({
    required PassParams params,
  }) async {
    try {
      var response = await DioProvider.post(
        ApiEndpoints.checkforgetpassword,
        data: params.toJson(),
      );

      if (response.statusCode == 200) {
        return PassRespone.fromJson(response.data);
      } else {
        return null;
      }
    } on Exception catch (e, st) {
      appLogger.e('checkforgetpassword failed', e, st);
      return null;
    }
  }

  static Future<PassRespone?> resetpassword({
    required PassParams params,
  }) async {
    appLogger.d('resetpassword request: ${params.toJson()}');
    try {
      var response = await DioProvider.post(
        ApiEndpoints.resetPassword,
        data: params.toJson(),
      );
      if (response.statusCode == 200) {
        return PassRespone.fromJson(response.data);
      } else {
        return null;
      }
    } on Exception catch (e, st) {
      appLogger.e('resetpassword failed', e, st);
      return null;
    }
  }
}
