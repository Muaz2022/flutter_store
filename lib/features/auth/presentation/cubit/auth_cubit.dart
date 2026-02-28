import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/local_storage_service.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> loginWithEmail({
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(milliseconds: 1200));

    // Mock validation
    if (email.isEmpty || !email.contains('@')) {
      emit(const AuthError('يرجى إدخال بريد إلكتروني صحيح'));
      return;
    }
    if (password.length < 6) {
      emit(const AuthError('كلمة المرور يجب أن تكون 6 أحرف على الأقل'));
      return;
    }

    await LocalStorageService.setLoggedIn(true);
    await LocalStorageService.setLoginMethod('email');
    emit(AuthSuccess());
  }

  Future<void> sendOtp({
    required String phone,
    required String countryCode,
  }) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(milliseconds: 1000));

    if (phone.isEmpty || phone.length < 9) {
      emit(const AuthError('يرجى إدخال رقم جوال صحيح'));
      return;
    }

    emit(AuthPhoneOtpSent(phone: phone, countryCode: countryCode));
  }

  Future<void> verifyOtp({
    required String otp,
    required String phone,
    required String countryCode,
  }) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(milliseconds: 800));

    if (otp != AppConstants.staticOtp) {
      emit(const AuthOtpError('رمز التحقق غير صحيح، حاول مرة أخرى'));
      return;
    }

    await LocalStorageService.setLoggedIn(true);
    await LocalStorageService.setLoginMethod('phone');
    emit(AuthSuccess());
  }

  Future<void> logout() async {
    await LocalStorageService.logout();
    emit(AuthInitial());
  }

  void resetToInitial() => emit(AuthInitial());
}
