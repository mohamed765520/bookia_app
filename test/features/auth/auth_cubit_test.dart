import 'package:bookia/features/auth/presentation/cubits/auth_cubit.dart';
import 'package:bookia/features/auth/presentation/cubits/auth_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bookia/features/auth/data/repo/auth_repo.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('AuthCubit', () {
    test('login fails with empty fields', () async {
      final cubit = AuthCubit();
      expect(cubit.state, isA<AuthInitial>());
      final future = cubit.login('', '');
      // after calling, state should first be AuthLoading
      expect(cubit.state, isA<AuthLoading>());
      await future;
      expect(cubit.state, isA<AuthFailure>());
    });

    test('login succeeds with valid credentials', () async {
      final cubit = AuthCubit();
      final future = cubit.login('test@example.com', 'password');
      expect(cubit.state, isA<AuthLoading>());
      await future;
      expect(cubit.state, isA<AuthSuccess>());
    });

    test('register fails with missing data', () async {
      final cubit = AuthCubit();
      final future = cubit.register('', '', '');
      expect(cubit.state, isA<AuthLoading>());
      await future;
      expect(cubit.state, isA<AuthFailure>());
    });

    test('register succeeds with valid data', () async {
      final cubit = AuthCubit();
      final future = cubit.register('Alice', 'alice@example.com', 'secret');
      expect(cubit.state, isA<AuthLoading>());
      await future;
      expect(cubit.state, isA<AuthSuccess>());
    });

    test('auto-login detects token after login', () async {
      // ensure token saved by performing login via repo
      final loginResult = await Future.microtask(
        () => AuthRepo.login(email: 'test@example.com', password: 'password'),
      );
      expect(loginResult['success'], true);

      final cubit = AuthCubit();
      final future = cubit.tryAutoLogin();
      await future;
      expect(cubit.state, isA<AuthSuccess>());
    });

    test('logout removes stored token', () async {
      // login to ensure a token is stored
      final loginResult = await AuthRepo.login(
        email: 'test@example.com',
        password: 'password',
      );
      expect(loginResult['success'], true);

      final cubit = AuthCubit();
      await cubit.tryAutoLogin();
      expect(cubit.state, isA<AuthSuccess>());

      cubit.logout();
      // After logout, a new cubit tryAutoLogin should show initial (no token)
      final cubit2 = AuthCubit();
      await cubit2.tryAutoLogin();
      expect(cubit2.state, isA<AuthInitial>());
    });
  });
}
