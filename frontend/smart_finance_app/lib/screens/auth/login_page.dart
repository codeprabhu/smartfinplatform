import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../theme.dart';
import 'signin_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _loading = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Text('Signed in successfully'),
      backgroundColor: AppColors.accent,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ));
  }

  void _goSignUp() => Navigator.push(
    context,
    PageRouteBuilder(
      pageBuilder: (_, a, _) => const SignInPage(),
      transitionsBuilder: (_, a, _, child) => SlideTransition(
        position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
            .animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
        child: child,
      ),
      transitionDuration: const Duration(milliseconds: 350),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 28.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),

              // Logo
              Container(
                width: 48.w,
                height: 48.w,
                decoration: BoxDecoration(
                  color: AppColors.iconBg,
                  borderRadius: BorderRadius.circular(14.r),
                ),
                child: Icon(Icons.show_chart_rounded,
                    color: Colors.white, size: 24.sp),
              ),
              SizedBox(height: 26.h),

              // Header
              Text(
                'Welcome back',
                style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                    letterSpacing: -0.5,
                    height: 1.2),
              ),
              SizedBox(height: 6.h),
              Text(
                'Sign in to your account',
                style: TextStyle(
                    fontSize: 14.sp, color: AppColors.muted, height: 1.5),
              ),
              SizedBox(height: 36.h),

              // Form
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Email
                    TextFormField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      style: TextStyle(fontSize: 15.sp, color: AppColors.primary),
                      decoration: _inputDecor(
                        label: 'Email address',
                        hint: 'you@example.com',
                        icon: Icons.mail_outline_rounded,
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return 'Please enter your email.';
                        }
                        final r = RegExp(
                            r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@(gmail|outlook|hotmail|rediffmail|icloud|yahoo)\.com$");
                        if (!r.hasMatch(v)) return 'Enter a valid email address.';
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),

                    // Password
                    TextFormField(
                      controller: _passCtrl,
                      obscureText: _obscure,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _login(),
                      style: TextStyle(fontSize: 15.sp, color: AppColors.primary),
                      decoration: _inputDecor(
                        label: 'Password',
                        hint: '••••••••',
                        icon: Icons.lock_outline_rounded,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscure
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.muted,
                            size: 20.sp,
                          ),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return 'Please enter your password.';
                        }
                        if (v.length < 6) {
                          return 'Password must be at least 6 characters.';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 10.h),

                    // Forgot password
                  // Forgot password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        'Forgot password?',
                        style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.accent,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                    SizedBox(height: 26.h),

                    // Sign in button
                    SizedBox(
                      width: double.infinity,
                      height: 52.h,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accent,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor:
                          AppColors.accent.withValues(alpha: 0.55),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13.r)),
                        ),
                        child: _loading
                            ? SizedBox(
                          width: 20.w,
                          height: 20.w,
                          child: const CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2.5),
                        )
                            : Text('Sign in',
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.2)),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40.h),

              // Sign up link
              Center(
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 14.sp, color: AppColors.muted),
                    children: [
                      const TextSpan(text: "Don't have an account? "),
                      TextSpan(
                        text: 'Sign up',
                        style: const TextStyle(
                            color: AppColors.accent,
                            fontWeight: FontWeight.w600),
                        recognizer: TapGestureRecognizer()..onTap = _goSignUp,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Input Decoration ─────────────────────────────────────────────────────────

InputDecoration _inputDecor({
  required String label,
  required String hint,
  required IconData icon,
  Widget? suffixIcon,
}) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    hintStyle: TextStyle(
        color: AppColors.muted.withValues(alpha: 0.5), fontSize: 14.sp),
    labelStyle:
    TextStyle(color: AppColors.muted, fontSize: 13.sp, letterSpacing: 0.3),
    floatingLabelStyle: TextStyle(
      color: AppColors.accent,
      fontSize: 12.sp,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.5,
    ),
    prefixIcon: Icon(icon, color: AppColors.muted, size: 19.sp),
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: AppColors.inputFill,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13.r),
      borderSide: const BorderSide(color: AppColors.border, width: 1.5),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13.r),
      borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13.r),
      borderSide: const BorderSide(color: AppColors.error, width: 1.5),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(13.r),
      borderSide: const BorderSide(color: AppColors.error, width: 1.5),
    ),
    contentPadding:
    EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
  );
}

// ── Forgot Password Sheet ────────────────────────────────────────────────────

class _ForgotPasswordSheet extends StatefulWidget {
  const _ForgotPasswordSheet();

  @override
  State<_ForgotPasswordSheet> createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<_ForgotPasswordSheet> {
  final _emailCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;
  bool _sent = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() { _loading = false; _sent = true; });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 28.h),
        decoration: BoxDecoration(
          color: AppColors.inputFill,
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2.r)),
              ),
            ),
            SizedBox(height: 24.h),
            if (!_sent) ...[
              Text('Reset password',
                  style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary)),
              SizedBox(height: 8.h),
              Text("Enter your email and we'll send you a reset link.",
                  style: TextStyle(
                      fontSize: 14.sp, color: AppColors.muted, height: 1.5)),
              SizedBox(height: 24.h),
              Form(
                key: _formKey,
                child: TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  style:
                  TextStyle(fontSize: 15.sp, color: AppColors.primary),
                  decoration: _inputDecor(
                    label: 'Email address',
                    hint: 'you@example.com',
                    icon: Icons.mail_outline_rounded,
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return 'Please enter your email.';
                    }
                    if (!v.contains('@')) return 'Enter a valid email.';
                    return null;
                  },
                ),
              ),
              SizedBox(height: 20.h),
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  onPressed: _loading ? null : _send,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13.r)),
                  ),
                  child: _loading
                      ? SizedBox(
                    width: 20.w,
                    height: 20.w,
                    child: const CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 2.5),
                  )
                      : Text('Send reset link',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 15.sp)),
                ),
              ),
            ] else ...[
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 64.w,
                      height: 64.w,
                      decoration: BoxDecoration(
                          color: AppColors.successBg,
                          borderRadius: BorderRadius.circular(20.r)),
                      child: Icon(Icons.mark_email_read_outlined,
                          color: AppColors.accent, size: 32.sp),
                    ),
                    SizedBox(height: 16.h),
                    Text('Check your inbox',
                        style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary)),
                    SizedBox(height: 8.h),
                    Text("We've sent a reset link to\n${_emailCtrl.text}",
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.muted,
                            height: 1.5),
                        textAlign: TextAlign.center),
                    SizedBox(height: 24.h),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Back to sign in',
                          style: TextStyle(
                              color: AppColors.accent,
                              fontWeight: FontWeight.w600,
                              fontSize: 15.sp)),
                    ),
                  ],
                ),
              ),
            ],
            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }
}