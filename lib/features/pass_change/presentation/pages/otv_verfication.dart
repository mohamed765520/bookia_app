import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/services/app_logger.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_style.dart';
import 'package:bookia/features/pass_change/presentation/cubits/pass_cubit.dart';
import 'package:bookia/features/pass_change/presentation/cubits/pass_state.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpVerification extends StatelessWidget {
  const OtpVerification({super.key});
  //String email;

  @override
  Widget build(BuildContext context) {
    PassCubit cubit = context.read<PassCubit>();

    return BlocListener<PassCubit, PassState>(
      listener: (context, state) {
        if (state is PassLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => Center(child: CircularProgressIndicator()),
          );
        } else if (state is PassSuccess) {
          Navigator.pop(context);
          pushTo(context, Routes.newpass);
        } else if (state is PassFailure) {
          Navigator.pop(context);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }
      },
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        builder:
            (context, child) => Scaffold(
              appBar: AppBar(
                leading: Container(
                  width: 41.w,
                  height: 41.w,
                  margin: EdgeInsets.only(left: 14, top: 14),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.greyColor, width: 1),
                    color: AppColors.backgroundColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
              body: Padding(
                padding: EdgeInsets.only(
                  right: 22.w,
                  left: 22.w,
                  top: 18.h,
                  bottom: 18.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('OTP Verification', style: TextStyles.styleSize30),
                    Text(
                      'Enter the verification code we just sent on ',
                      style: TextStyles.styleSize16.copyWith(
                        fontSize: 16.sp,
                        color: AppColors.textGreycolor,
                      ),
                    ),
                    Text(
                      'your email address.',
                      style: TextStyles.styleSize16.copyWith(
                        fontSize: 16.sp,
                        color: AppColors.textGreycolor,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        6,
                        (index) => SizedBox(
                          width: 50.w,
                          height: 60.w,
                          child: Form(
                            key: cubit.formKeys[index],
                            child: TextFormField(
                              controller: cubit.verifycodeControllers[index],
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                hintText: '0',
                                hintStyle: TextStyles.styleSize22.copyWith(
                                  fontSize: 22.sp,
                                ),
                              ),
                              style: TextStyles.styleSize22.copyWith(
                                fontSize: 22.sp,
                              ),
                              keyboardType: TextInputType.number,
                              maxLength: 1,
                              buildCounter:
                                  (
                                    context, {
                                    required currentLength,
                                    required isFocused,
                                    maxLength,
                                  }) => null,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 38.h),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 50),
                        backgroundColor: AppColors.colorMainButtton,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        if (cubit.formKeys[0].currentState!.validate() &&
                            cubit.formKeys[1].currentState!.validate() &&
                            cubit.formKeys[2].currentState!.validate() &&
                            cubit.formKeys[3].currentState!.validate() &&
                            cubit.formKeys[4].currentState!.validate() &&
                            cubit.formKeys[5].currentState!.validate()) {
                          //cubit.emailController.text = email;
                          appLogger.d(
                            'otp submit for email: ${cubit.emailController.text}',
                          );
                          cubit.checkforgetpassword();
                        }
                      },
                      child: Text(
                        'Send Code',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Spacer(),
                    Center(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Didn’t received code? ',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.darkColor,
                              ),
                            ),
                            TextSpan(
                              text: 'Resend',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.colorMainButtton,
                              ),
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      //pushTo(context, Routes.);
                                    },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
