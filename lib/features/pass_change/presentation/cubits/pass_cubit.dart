import 'package:bookia/core/services/app_logger.dart';
import 'package:bookia/features/pass_change/data/model/pass_params.dart';
import 'package:bookia/features/pass_change/data/repo/pass_repo.dart';
import 'package:bookia/features/pass_change/presentation/cubits/pass_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PassCubit extends Cubit<PassState> {
  var foemKey = GlobalKey<FormState>();
  var foemKeyNew = GlobalKey<FormState>();
  List<GlobalKey<FormState>> formKeys = List.generate(
    6,
    (index) => GlobalKey<FormState>(),
  );
  List<TextEditingController> verifycodeControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var passwordConfirmController = TextEditingController();
  String verification = '';

  PassCubit() : super(PassInitial());

  String get verifycode =>
      verifycodeControllers.map((controller) => controller.text).join();
  Future<void> forgotPassword() async {
    emit(PassLoading());

    final response = await PassRepo.forgotPassword(
      params: PassParams(email: emailController.text),
    );
    if (response != null) {
      emit(PassSuccess());
      //clearAllFeilds();
    } else {
      emit(PassFailure("Request failed"));
    }
  }

  Future<void> checkforgetpassword() async {
    emit(PassLoading());
    verification = verifycode;
    final response = await PassRepo.checkforgetpassword(
      params: PassParams(
        verifyCode: int.parse(verification),
        email: emailController.text,
      ),
    );
    appLogger.d('checkforgetpassword response: $response');
    if (response != null) {
      clearAllFeilds();
      emit(PassSuccess());
    } else {
      emit(PassFailure("Request failed"));
    }
  }

  Future<void> resetPassword() async {
    emit(PassLoading());

    final response = await PassRepo.resetpassword(
      params: PassParams(
        verifyCode: int.parse(verification),
        newPassword: passwordController.text,
        newPasswordConfirmation: passwordConfirmController.text,
      ),
    );

    if (response != null) {
      emit(PassSuccess());
      clearAllFeilds();
      verification = '';
    } else {
      emit(PassFailure("Request failed"));
    }
  }

  clearAllFeilds() {
    for (var controller in verifycodeControllers) {
      controller.clear();
    }
    foemKey.currentState?.reset();
    foemKeyNew.currentState?.reset();
    emailController.clear();
    passwordController.clear();
    passwordConfirmController.clear();
  }
}
