import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_style.dart';
import 'package:bookia/features/auth/presentation/pages/login.dart';
import 'package:bookia/features/pass_change/presentation/cubits/pass_cubit.dart';
import 'package:bookia/features/pass_change/presentation/cubits/pass_state.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgotPassward extends StatelessWidget {
  const ForgotPassward({super.key});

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
          pushTo(context, Routes.otp);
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
                    Text('Forgot Password ?', style: TextStyles.styleSize30),
                    Text(
                      'Don\'t worry! It occurs. Please enter the email',
                      style: TextStyles.styleSize16.copyWith(
                        fontSize: 16.sp,
                        color: AppColors.textGreycolor,
                      ),
                    ),
                    Text(
                      'address linked with your account. ',
                      style: TextStyles.styleSize16.copyWith(
                        fontSize: 16.sp,
                        color: AppColors.textGreycolor,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    Form(
                      key: cubit.foemKey,
                      child: TextFormField(
                        controller: cubit.emailController,
                        decoration: InputDecoration(
                          hintText: 'Enter your email',
                          hintStyle: TextStyles.styleSize15,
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
                        if (cubit.foemKey.currentState!.validate()) {
                          cubit.forgotPassword();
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
                              text: 'Remember Password?',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.darkColor,
                              ),
                            ),
                            TextSpan(
                              text: 'Login',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.colorMainButtton,
                              ),
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => Login(),
                                        ),
                                      );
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
