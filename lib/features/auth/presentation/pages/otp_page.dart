// ignore_for_file: deprecated_member_use, curly_braces_in_flow_control_structures

import 'dart:async';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../cubit/auth_cubit.dart';

class OtpPage extends StatefulWidget {
  final String phone;
  final String countryCode;

  const OtpPage({
    super.key,
    required this.phone,
    required this.countryCode,
  });

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  int _secondsLeft = 60;
  Timer? _timer;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _startTimer();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes[0].requestFocus();
    });
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = 60);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft == 0) {
        t.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var c in _controllers) c.dispose();
    for (var f in _focusNodes) f.dispose();
    super.dispose();
  }

  String get _otp => _controllers.map((c) => c.text).join();

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('التحقق من رقم الجوال'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_forward_ios_rounded),
            onPressed: () {
              context.read<AuthCubit>().resetToInitial();
              Navigator.pop(context);
            },
          ),
        ),
        body: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccess) {
              Navigator.pushNamedAndRemoveUntil(
                  context, '/home', (route) => false);
            } else if (state is AuthOtpError) {
              setState(() => _errorText = state.message);
              for (var c in _controllers) c.clear();
              _focusNodes[0].requestFocus();
            }
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 20),
                FadeInDown(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.message_rounded,
                      size: 52,
                      color: AppTheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                FadeInDown(
                  delay: const Duration(milliseconds: 100),
                  child: Text(
                    'أدخل رمز التحقق',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ),
                const SizedBox(height: 12),
                FadeInDown(
                  delay: const Duration(milliseconds: 200),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: Theme.of(context).textTheme.bodyMedium,
                      children: [
                        const TextSpan(
                            text: 'تم إرسال رمز مكون من 4 أرقام إلى\n'),
                        TextSpan(
                          text: '${widget.countryCode} ${widget.phone}',
                          style: const TextStyle(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                FadeInUp(
                  delay: const Duration(milliseconds: 300),
                  child: _buildOtpFields(),
                ),
                if (_errorText != null) ...[
                  const SizedBox(height: 12),
                  FadeIn(
                    child: Text(
                      _errorText!,
                      style: const TextStyle(
                        color: AppTheme.error,
                        fontSize: 13,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                _buildResendSection(),
                const SizedBox(height: 32),
                BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    return AppButton(
                      text: 'تحقق',
                      isLoading: state is AuthLoading,
                      onPressed: () {
                        if (_otp.length == 4) {
                          setState(() => _errorText = null);
                          context.read<AuthCubit>().verifyOtp(
                                otp: _otp,
                                phone: widget.phone,
                                countryCode: widget.countryCode,
                              );
                        }
                      },
                    );
                  },
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.warning.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.lightbulb_outline_rounded,
                          color: AppTheme.warning, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'للتجربة: استخدم الرمز 0000',
                        style: TextStyle(
                          color: AppTheme.warning,
                          fontSize: 13,
                          fontFamily: 'Cairo',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOtpFields() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (i) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: SizedBox(
            width: 64,
            height: 72,
            child: TextFormField(
              controller: _controllers[i],
              focusNode: _focusNodes[i],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
                fontFamily: 'Cairo',
              ),
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: _errorText != null
                    ? AppTheme.error.withOpacity(0.08)
                    : const Color(0xFFF3F4F6),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: _errorText != null
                      ? const BorderSide(color: AppTheme.error, width: 1.5)
                      : BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide:
                      const BorderSide(color: AppTheme.primary, width: 2.5),
                ),
              ),
              onChanged: (value) {
                setState(() => _errorText = null);
                if (value.isNotEmpty && i < 3) {
                  _focusNodes[i + 1].requestFocus();
                } else if (value.isEmpty && i > 0) {
                  _focusNodes[i - 1].requestFocus();
                }
              },
            ),
          ),
        );
      }),
    );
  }

  Widget _buildResendSection() {
    if (_secondsLeft > 0) {
      return Text(
        'إعادة الإرسال خلال $_secondsLeft ثانية',
        style: const TextStyle(
          color: AppTheme.textSecondary,
          fontFamily: 'Cairo',
          fontSize: 13,
        ),
      );
    }
    return TextButton(
      onPressed: _startTimer,
      child: const Text(
        'إعادة إرسال الرمز',
        style: TextStyle(
          color: AppTheme.primary,
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    );
  }
}
