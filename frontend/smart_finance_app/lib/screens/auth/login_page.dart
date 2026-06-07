import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../main.dart';
import 'signin_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isObscured = true;
  bool _isLoading = false;

  bool get _isDark => themeNotifier.value == ThemeMode.dark;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Signed in successfully'),
            backgroundColor: _isDark ? const Color(0xFF5C7CFF) : const Color(0xFF1B2B5E),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, __, ___) {
        final isDark = _isDark;
        final primary    = isDark ? const Color(0xFFE8ECFF) : const Color(0xFF0D1B3E);
        final accent     = isDark ? const Color(0xFF5C7CFF) : const Color(0xFF1B2B5E);
        final surface    = isDark ? const Color(0xFF0A0F1E) : const Color(0xFFF9F9FC);
        final border     = isDark ? const Color(0xFF1F2A45) : const Color(0xFFE4E6F0);
        final muted      = isDark ? const Color(0xFF6B7494) : const Color(0xFF8A90A8);
        final inputFill  = isDark ? const Color(0xFF111827) : Colors.white;
        final iconBg     = isDark ? const Color(0xFF1A2442) : const Color(0xFF1B2B5E);
        final toggleBg   = isDark ? const Color(0xFF1A2442) : const Color(0xFFEEF2FF);
        final toggleIcon = isDark ? const Color(0xFFFFD54F) : const Color(0xFF1B2B5E);
        const error      = Color(0xFFEF4444);

        InputDecoration inputDec({
          required String label,
          required String hint,
          required IconData icon,
          Widget? suffix,
        }) {
          return InputDecoration(
            labelText: label,
            hintText: hint,
            hintStyle: TextStyle(color: muted.withOpacity(0.5), fontSize: 14.sp),
            labelStyle: TextStyle(color: muted, fontSize: 13.sp),
            floatingLabelStyle: TextStyle(color: accent, fontSize: 12.sp, fontWeight: FontWeight.w600),
            prefixIcon: Icon(icon, color: muted, size: 19.sp),
            suffixIcon: suffix,
            filled: true,
            fillColor: inputFill,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13.r),
              borderSide: BorderSide(color: border, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13.r),
              borderSide: BorderSide(color: accent, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13.r),
              borderSide: const BorderSide(color: error, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13.r),
              borderSide: const BorderSide(color: error, width: 1.5),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          );
        }

        return Scaffold(
          backgroundColor: surface,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 28.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 24.h),

                  // Top bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        decoration: BoxDecoration(
                          color: iconBg,
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: const Icon(Icons.show_chart_rounded, color: Colors.white, size: 24),
                      ),
                      GestureDetector(
                        onTap: () => themeNotifier.value =
                        isDark ? ThemeMode.light : ThemeMode.dark,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          width: 44.w,
                          height: 44.h,
                          decoration: BoxDecoration(
                            color: toggleBg,
                            borderRadius: BorderRadius.circular(13.r),
                            border: Border.all(color: border, width: 1.5),
                          ),
                          child: Icon(
                            isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                            color: toggleIcon,
                            size: 20.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 26.h),

                  // Header
                  Text('Welcome back',
                      style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.w700, color: primary, letterSpacing: -0.5)),
                  SizedBox(height: 6.h),
                  Text('Sign in to your account',
                      style: TextStyle(fontSize: 14.sp, color: muted)),
                  SizedBox(height: 36.h),

                  // Form
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Email
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          style: TextStyle(fontSize: 15.sp, color: primary),
                          decoration: inputDec(
                            label: 'Email address',
                            hint: 'you@example.com',
                            icon: Icons.mail_outline_rounded,
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Please enter your email.';
                            final r = RegExp(r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@(gmail\.com|rediffmail\.com|hotmail\.com|outlook\.com|yahoo\.com|icloud\.com)+");
                            if (!r.hasMatch(v)) return 'Enter a valid email address.';
                            return null;
                          },
                        ),
                        SizedBox(height: 16.h),

                        // Password
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _isObscured,
                          textInputAction: TextInputAction.done,
                          style: TextStyle(fontSize: 15.sp, color: primary),
                          decoration: inputDec(
                            label: 'Password',
                            hint: '••••••••',
                            icon: Icons.lock_outline_rounded,
                            suffix: IconButton(
                              icon: Icon(
                                _isObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                color: muted,
                                size: 20.sp,
                              ),
                              onPressed: () => setState(() => _isObscured = !_isObscured),
                            ),
                          ),
                          onFieldSubmitted: (_) => _handleLogin(),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Please enter your password.';
                            if (v.length < 6) return 'Password must be at least 6 characters.';
                            return null;
                          },
                        ),
                        SizedBox(height: 10.h),

                        // Forgot password
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'Forgot password?',
                            style: TextStyle(fontSize: 13.sp, color: accent, fontWeight: FontWeight.w600),
                          ),
                        ),
                        SizedBox(height: 26.h),

                        // Sign In button
                        SizedBox(
                          width: double.infinity,
                          height: 52.h,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _handleLogin,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accent,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor: accent.withOpacity(0.55),
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13.r)),
                            ),
                            child: _isLoading
                                ? SizedBox(
                              width: 20.w,
                              height: 20.h,
                              child: const CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
                            )
                                : Text('Sign in',
                                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),

                  // Sign Up link
                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 14.sp, color: muted),
                        children: [
                          const TextSpan(text: "Don't have an account? "),
                          TextSpan(
                            text: 'Sign up',
                            style: TextStyle(color: accent, fontWeight: FontWeight.w600),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const SignInPage()),
                              ),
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
      },
    );
  }
}
