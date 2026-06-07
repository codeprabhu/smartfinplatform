import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../main.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({Key? key}) : super(key: key);

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isPasswordObscured = true;
  bool _isConfirmObscured = true;
  bool _isLoading = false;

  bool get _isDark => themeNotifier.value == ThemeMode.dark;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  int _passwordStrength(String password) {
    if (password.isEmpty) return -1;
    int score = 0;
    if (password.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(password) && RegExp(r'[0-9]').hasMatch(password)) score++;
    if (RegExp(r'[!@#\$&*~%^]').hasMatch(password)) score++;
    return score.clamp(0, 2);
  }

  Future<void> _handleSignUp() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Account created successfully! 🎉'),
            backgroundColor: _isDark ? const Color(0xFF5C7CFF) : const Color(0xFF1B2B5E),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          ),
        );
        await Future.delayed(const Duration(milliseconds: 800));
        if (mounted) Navigator.pop(context);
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

        final passwordText = _passwordController.text;
        final strength = _passwordStrength(passwordText);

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
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 44.w,
                          height: 44.h,
                          decoration: BoxDecoration(
                            color: toggleBg,
                            borderRadius: BorderRadius.circular(13.r),
                            border: Border.all(color: border, width: 1.5),
                          ),
                          child: Icon(Icons.arrow_back_ios_new_rounded, color: primary, size: 18.sp),
                        ),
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
                  SizedBox(height: 28.h),

                  // Header
                  Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(14.r)),
                    child: const Icon(Icons.person_add_alt_1_rounded, color: Colors.white, size: 24),
                  ),
                  SizedBox(height: 20.h),
                  Text('Create account',
                      style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.w700, color: primary, letterSpacing: -0.5)),
                  SizedBox(height: 6.h),
                  Text('Start managing your finances today',
                      style: TextStyle(fontSize: 14.sp, color: muted)),
                  SizedBox(height: 32.h),

                  // Form
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Full Name
                        TextFormField(
                          controller: _nameController,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                          textCapitalization: TextCapitalization.words,
                          style: TextStyle(fontSize: 15.sp, color: primary),
                          decoration: inputDec(label: 'Full name', hint: 'John Appleseed', icon: Icons.person_outline_rounded),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) return 'Please enter your name.';
                            if (v.trim().length < 2) return 'Name must be at least 2 characters.';
                            return null;
                          },
                        ),
                        SizedBox(height: 16.h),

                        // Email
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          style: TextStyle(fontSize: 15.sp, color: primary),
                          decoration: inputDec(label: 'Email address', hint: 'you@example.com', icon: Icons.mail_outline_rounded),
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
                          obscureText: _isPasswordObscured,
                          textInputAction: TextInputAction.next,
                          style: TextStyle(fontSize: 15.sp, color: primary),
                          onChanged: (_) => setState(() {}),
                          decoration: inputDec(
                            label: 'Password',
                            hint: '••••••••',
                            icon: Icons.lock_outline_rounded,
                            suffix: IconButton(
                              icon: Icon(
                                _isPasswordObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                color: muted, size: 20.sp,
                              ),
                              onPressed: () => setState(() => _isPasswordObscured = !_isPasswordObscured),
                            ),
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Please enter a password.';
                            if (v.length < 6) return 'Password must be at least 6 characters.';
                            return null;
                          },
                        ),

                        // Password strength
                        if (passwordText.isNotEmpty) ...[
                          SizedBox(height: 10.h),
                          Row(
                            children: List.generate(3, (i) {
                              final colors = [const Color(0xFFEF4444), const Color(0xFFF59E0B), const Color(0xFF10B981)];
                              final activeColor = strength >= 0 ? colors[strength] : Colors.transparent;
                              return Expanded(
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  margin: EdgeInsets.only(right: i < 2 ? 6.w : 0),
                                  height: 4.h,
                                  decoration: BoxDecoration(
                                    color: i <= strength ? activeColor : border,
                                    borderRadius: BorderRadius.circular(4.r),
                                  ),
                                ),
                              );
                            }),
                          ),
                          SizedBox(height: 6.h),
                          Text(
                            strength == 0 ? 'Password strength: Weak' : strength == 1 ? 'Password strength: Fair' : 'Password strength: Strong',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              color: strength == 0 ? const Color(0xFFEF4444) : strength == 1 ? const Color(0xFFF59E0B) : const Color(0xFF10B981),
                            ),
                          ),
                        ],
                        SizedBox(height: 16.h),

                        // Confirm Password
                        TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: _isConfirmObscured,
                          textInputAction: TextInputAction.done,
                          style: TextStyle(fontSize: 15.sp, color: primary),
                          decoration: inputDec(
                            label: 'Confirm password',
                            hint: '••••••••',
                            icon: Icons.lock_outline_rounded,
                            suffix: IconButton(
                              icon: Icon(
                                _isConfirmObscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                color: muted, size: 20.sp,
                              ),
                              onPressed: () => setState(() => _isConfirmObscured = !_isConfirmObscured),
                            ),
                          ),
                          onFieldSubmitted: (_) => _handleSignUp(),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Please confirm your password.';
                            if (v != _passwordController.text) return 'Passwords do not match.';
                            return null;
                          },
                        ),
                        SizedBox(height: 28.h),

                        // Create Account button
                        SizedBox(
                          width: double.infinity,
                          height: 52.h,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _handleSignUp,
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
                                : Text('Create account',
                                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.h),

                  // Sign In link
                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: TextStyle(fontSize: 14.sp, color: muted),
                        children: [
                          const TextSpan(text: 'Already have an account? '),
                          TextSpan(
                            text: 'Sign in',
                            style: TextStyle(color: accent, fontWeight: FontWeight.w600),
                            recognizer: TapGestureRecognizer()..onTap = () => Navigator.pop(context),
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