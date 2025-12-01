import 'package:bookia/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:bookia/features/auth/presentation/pages/login.dart';
import 'package:bookia/features/auth/presentation/pages/register.dart';
import 'package:bookia/features/home/presentation/pages/home.dart';
import 'package:bookia/features/pass_change/presentation/cubits/pass_cubit.dart';
import 'package:bookia/features/pass_change/presentation/pages/forgot_passward.dart';
import 'package:bookia/features/pass_change/presentation/pages/new_password.dart';
import 'package:bookia/features/pass_change/presentation/pages/otv_verfication.dart';
import 'package:bookia/features/pass_change/presentation/pages/password_changed.dart';
import 'package:bookia/features/splash/screens/splash.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class Routes {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String forgotPassword = '/forgot_password';
  static const String passchange = '/pass_change';
  static const String otp = '/otp';
  static const String newpass = '/new_pass';
  static const String settings = '/settings';

  static final routes = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: splash, builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: login,
        builder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubit(),
              child: const Login(),
            ),
      ),
      GoRoute(
        path: register,
        builder:
            (context, state) => BlocProvider(
              create: (context) => AuthCubit(),
              child: const Register(),
            ),
      ),
      GoRoute(path: home, builder: (context, state) => const Home()),
      GoRoute(
        path: forgotPassword,
        builder:
            (context, state) => BlocProvider(
              create: (context) => PassCubit(),
              child: const ForgotPassward(),
            ),
      ),
      GoRoute(
        path: passchange,
        builder:
            (context, state) => BlocProvider(
              create: (context) => PassCubit(),
              child: const PasswordChanged(),
            ),
      ),
      GoRoute(
        path: otp,
        builder:
            (context, state) => BlocProvider(
              create: (context) => PassCubit(),
              child: const OtpVerification(),
            ),
      ),
      GoRoute(
        path: newpass,
        builder:
            (context, state) => BlocProvider(
              create: (context) => PassCubit(),
              child: const NewPassword(),
            ),
      ),
    ],
  );
}
