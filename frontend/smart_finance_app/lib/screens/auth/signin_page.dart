import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../theme.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _loading = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Text('Account created successfully! 🎉'),
      backgroundColor: AppColors.accent,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ));
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) Navigator.pop(context);
  }

  int _strength(String p) {
    if (p.isEmpty) return -1;
    int s = 0;
    if (p.length >= 8) s++;
    if (RegExp(r'[A-Z]').hasMatch(p) && RegExp(r'[0-9]').hasMatch(p)) s++;
    if (RegExp(r'[!@#\$&*~%^]').hasMatch(p)) s++;
    return s.clamp(0, 2);
  }

  @override
  Widget build(BuildContext context) {
    final strength = _strength(_passCtrl.text);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 28.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),

              // Back button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 44.w,
                  height: 44.w,
                  decoration: BoxDecoration(
                    color: AppColors.successBg,
                    borderRadius: BorderRadius.circular(13.r),
                    border: const Border.fromBorderSide(
                        BorderSide(color: AppColors.border, width: 1.5)),
                  ),
                  child: Icon(Icons.arrow_back_ios_new_rounded,
                      color: AppColors.primary, size: 18.sp),
                ),
              ),
              SizedBox(height: 28.h),

              // Header icon
              Container(
                width: 48.w,
                height: 48.w,
                decoration: BoxDecoration(
                    color: AppColors.iconBg,
                    borderRadius: BorderRadius.circular(14.r)),
                child: Icon(Icons.person_add_alt_1_rounded,
                    color: Colors.white, size: 24.sp),
              ),
              SizedBox(height: 20.h),
              Text('Create account',
                  style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                      letterSpacing: -0.5,
                      height: 1.2)),
              SizedBox(height: 6.h),
              Text('Start managing your finances today',
                  style: TextStyle(
                      fontSize: 14.sp, color: AppColors.muted, height: 1.5)),
              SizedBox(height: 32.h),

              // Form
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Full Name
                    TextFormField(
                      controller: _nameCtrl,
                      keyboardType: TextInputType.name,
                      textInputAction: TextInputAction.next,
                      textCapitalization: TextCapitalization.words,
                      style: TextStyle(fontSize: 15.sp, color: AppColors.primary),
                      decoration: _inputDecor(
                        label: 'Full name',
                        hint: 'John Appleseed',
                        icon: Icons.person_outline_rounded,
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Please enter your name.';
                        }
                        if (v.trim().length < 2) {
                          return 'Name must be at least 2 characters.';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.h),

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
                      obscureText: _obscurePass,
                      textInputAction: TextInputAction.next,
                      onChanged: (_) => setState(() {}),
                      style: TextStyle(fontSize: 15.sp, color: AppColors.primary),
                      decoration: _inputDecor(
                        label: 'Password',
                        hint: '••••••••',
                        icon: Icons.lock_outline_rounded,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePass
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.muted,
                            size: 20.sp,
                          ),
                          onPressed: () =>
                              setState(() => _obscurePass = !_obscurePass),
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return 'Please enter a password.';
                        }
                        if (v.length < 6) {
                          return 'Password must be at least 6 characters.';
                        }
                        return null;
                      },
                    ),

                    // Strength indicator
                    if (_passCtrl.text.isNotEmpty) ...[
                      SizedBox(height: 10.h),
                      _StrengthBar(strength: strength),
                    ],
                    SizedBox(height: 16.h),

                    // Confirm Password
                    TextFormField(
                      controller: _confirmCtrl,
                      obscureText: _obscureConfirm,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _signUp(),
                      style: TextStyle(fontSize: 15.sp, color: AppColors.primary),
                      decoration: _inputDecor(
                        label: 'Confirm password',
                        hint: '••••••••',
                        icon: Icons.lock_outline_rounded,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureConfirm
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.muted,
                            size: 20.sp,
                          ),
                          onPressed: () => setState(
                                  () => _obscureConfirm = !_obscureConfirm),
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) {
                          return 'Please confirm your password.';
                        }
                        if (v != _passCtrl.text) {
                          return 'Passwords do not match.';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 28.h),

                    // Create account button
                    SizedBox(
                      width: double.infinity,
                      height: 52.h,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _signUp,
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
                            : Text('Create account',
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

              // Sign in link
              Center(
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 14.sp, color: AppColors.muted),
                    children: [
                      const TextSpan(text: 'Already have an account? '),
                      TextSpan(
                        text: 'Sign in',
                        style: const TextStyle(
                            color: AppColors.accent,
                            fontWeight: FontWeight.w600),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => Navigator.pop(context),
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
    contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
  );
}

// ── Password Strength Bar ────────────────────────────────────────────────────

class _StrengthBar extends StatelessWidget {
  final int strength;
  const _StrengthBar({required this.strength});

  @override
  Widget build(BuildContext context) {
    const labels = ['Weak', 'Fair', 'Strong'];
    const barColors = [Color(0xFFEF4444), Color(0xFFF59E0B), Color(0xFF10B981)];

    final color = strength >= 0 ? barColors[strength] : Colors.transparent;
    final label =
    strength >= 0 ? 'Password strength: ${labels[strength]}' : '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(
            3,
                (i) => Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: EdgeInsets.only(right: i < 2 ? 6.w : 0),
                height: 4.h,
                decoration: BoxDecoration(
                  color: i <= strength ? color : AppColors.border,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 6.h),
        Text(label,
            style: TextStyle(
                fontSize: 12.sp, color: color, fontWeight: FontWeight.w500)),
      ],
    );
  }
}