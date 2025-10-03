import 'package:bookia/core/constant/app_image.dart';
import 'package:bookia/core/routes/navigations.dart';
import 'package:bookia/core/routes/routes.dart';
import 'package:bookia/core/utils/app_colors.dart';
import 'package:bookia/core/utils/text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PasswordChanged extends StatelessWidget {
  const PasswordChanged({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              Spacer(),
              SvgPicture.asset(AppImage.passwordChangedSvg),
              SizedBox(height: 35),
              Text('Password Changed!', style: TextStyles.styleSize26),
              Text(
                'Your password has been changed',
                style: TextStyles.styleSize15.copyWith(
                  color: AppColors.textGreycolor,
                ),
              ),
              Text(
                'your email address.',
                style: TextStyles.styleSize15.copyWith(
                  color: AppColors.textGreycolor,
                ),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: AppColors.colorMainButtton,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  pushTo(context, Routes.login);
                },
                child: Text(
                  'Back to Login',
                  style: TextStyles.styleSize15.copyWith(color: Colors.white),
                ),
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
