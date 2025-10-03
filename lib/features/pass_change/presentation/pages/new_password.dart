import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_style.dart';
import 'package:bookia/features/pass_change/presentation/cubits/pass_cubit.dart';
import 'package:bookia/features/pass_change/presentation/cubits/pass_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewPassword extends StatelessWidget {
  const NewPassword({super.key});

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
          pushTo(context, Routes.passchange);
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
                    border: Border.all(color: Colors.grey, width: 1),
                    color: Colors.white,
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
                    Text('Create new password', style: TextStyles.styleSize30),
                    Text(
                      'Your new password must be unique from those',
                      style: TextStyles.styleSize16.copyWith(
                        fontSize: 16.sp,
                        color: AppColors.textGreycolor,
                      ),
                    ),
                    Text(
                      'previously used.',
                      style: TextStyles.styleSize16.copyWith(
                        fontSize: 16.sp,
                        color: AppColors.textGreycolor,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    Form(
                      key: cubit.foemKeyNew,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: cubit.passwordController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey[200],
                              hintText: 'New Password',
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.white),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                          SizedBox(height: 15.h),
                          TextFormField(
                            controller: cubit.passwordConfirmController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.grey[200],
                              hintText: 'Confirm Password',
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30.h),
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
                          cubit.resetPassword();
                        }
                      },
                      child: Text(
                        'reset password',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
