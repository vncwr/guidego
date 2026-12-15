import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/cantilan_data.dart';
import '../models/guidego_models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onFinished,
    this.autoAdvanceDuration = const Duration(milliseconds: 1900),
  });

  final VoidCallback onFinished;
  final Duration autoAdvanceDuration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  late final AnimationController _animController;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
    _fade = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));

    _timer = Timer(widget.autoAdvanceDuration, () {
      if (mounted) widget.onFinished();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.teal950,
      body: GestureDetector(
        onTap: widget.onFinished,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const GuideNetworkImage(url: AppPhotos.palawan),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.6, 1.0],
                  colors: [
                    const Color(0xFF052A30).withValues(alpha: 0.35),
                    const Color(0xFF05363D).withValues(alpha: 0.76),
                    const Color(0xFF063E45),
                  ],
                ),
              ),
            ),
            const Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(painter: _SplashRoutesPainter()),
              ),
            ),
            Center(
              child: FadeTransition(
                opacity: _fade,
                child: SlideTransition(
                  position: _slide,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const GuideLogo(light: true, large: true),
                      const SizedBox(height: 12),
                      Text(
                        'Discover Cantilan. Explore. Experience.',
                        style: AppText.body(
                          14,
                          color: AppColors.white.withValues(alpha: 0.86),
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 38 + MediaQuery.paddingOf(context).bottom,
              child: Text(
                'YOUR JOURNEY STARTS HERE',
                textAlign: TextAlign.center,
                style: AppText.eyebrow(
                  size: 10,
                  color: AppColors.white.withValues(alpha: 0.72),
                ).copyWith(letterSpacing: 2.2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SplashRoutesPainter extends CustomPainter {
  const _SplashRoutesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    _drawDashedCircle(canvas, Offset(size.width - 10, -10), 105, paint);
    _drawDashedCircle(canvas, Offset(-20, size.height - 190), 145, paint);
  }

  void _drawDashedCircle(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint,
  ) {
    const dashCount = 48;
    const step = (2 * math.pi) / dashCount;
    for (var i = 0; i < dashCount; i++) {
      final startAngle = i * step;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        step * 0.55,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AuthShell extends StatelessWidget {
  const _AuthShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: 155 + topPad,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFFD9F1ED), Color(0xFFF8F2E7)],
                        ),
                      ),
                      child: Stack(
                        clipBehavior: Clip.hardEdge,
                        children: [
                          Positioned(
                            right: 38,
                            top: 20 + topPad,
                            child: Container(
                              width: 62,
                              height: 62,
                              decoration: BoxDecoration(
                                color: AppColors.gold.withValues(alpha: 0.62),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          Positioned(
                            left: -50,
                            bottom: -24,
                            child: Transform.rotate(
                              angle: -0.14,
                              child: Container(
                                width: 270,
                                height: 90,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFB4D8D2),
                                  borderRadius: BorderRadius.circular(135),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            right: -85,
                            bottom: -30,
                            child: Transform.rotate(
                              angle: -0.14,
                              child: Container(
                                width: 250,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF7FB9B1),
                                  borderRadius: BorderRadius.circular(125),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 24 + topPad),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24),
                        child: GuideLogo(),
                      ),
                      const SizedBox(height: 36),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(28),
                          ),
                        ),
                        child: child,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.hint,
    this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.suffix,
  });

  final String label;
  final String hint;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.body(12.5, weight: FontWeight.w700)),
        const SizedBox(height: 7),
        Container(
          height: 49,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  obscureText: obscureText,
                  keyboardType: keyboardType,
                  style: AppText.body(14),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                    hintText: hint,
                    hintStyle: AppText.body(13.5, color: AppColors.placeholder),
                  ),
                ),
              ),
              ?suffix,
            ],
          ),
        ),
      ],
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _passwordVisible = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    final email = _emailController.text.trim();
    if (email.isNotEmpty) {
      widget.controller.updateProfile(
        name: widget.controller.userName,
        email: email,
        location: widget.controller.userLocation,
      );
    }
    widget.controller.go(AppScreen.home, clearHistory: true);
  }

  @override
  Widget build(BuildContext context) {
    return _AuthShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'WELCOME TO YOUR NEXT ADVENTURE',
            style: AppText.eyebrow(size: 10),
          ),
          const SizedBox(height: 8),
          Text('Welcome Back!', style: AppText.heading(29)),
          const SizedBox(height: 4),
          Text(
            'Log in to discover the beauty of Cantilan.',
            style: AppText.body(14, color: AppColors.muted, height: 1.5),
          ),
          const SizedBox(height: 24),
          _LabeledField(
            label: 'Email address',
            hint: 'traveler@email.com',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 14),
          _LabeledField(
            label: 'Password',
            hint: 'Enter your password',
            controller: _passwordController,
            obscureText: !_passwordVisible,
            suffix: IconButton(
              onPressed: () =>
                  setState(() => _passwordVisible = !_passwordVisible),
              tooltip: _passwordVisible ? 'Hide password' : 'Show password',
              icon: Icon(
                _passwordVisible
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.muted,
                size: 20,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Password recovery link sent (simulated in prototype).',
                    ),
                  ),
                );
              },
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'Forgot Password?',
                style: AppText.body(
                  13,
                  color: AppColors.teal800,
                  weight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          GuideButton(
            expand: true,
            onPressed: _login,
            child: const Text('Log In'),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Expanded(child: Divider(color: AppColors.line)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'or continue with',
                  style: AppText.body(11.5, color: const Color(0xFF9AA7A9)),
                ),
              ),
              const Expanded(child: Divider(color: AppColors.line)),
            ],
          ),
          const SizedBox(height: 16),
          GuideButton(
            expand: true,
            variant: GuideButtonVariant.secondary,
            onPressed: () =>
                widget.controller.go(AppScreen.home, clearHistory: true),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.g_mobiledata_rounded, size: 24),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    'Continue with Google',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body(14, weight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Center(
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'Don’t have an account? ',
                  style: AppText.body(13, color: AppColors.muted),
                ),
                GestureDetector(
                  onTap: () => widget.controller.go(AppScreen.register),
                  child: Text(
                    'Register',
                    style: AppText.body(
                      13,
                      color: AppColors.teal800,
                      weight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, required this.controller});

  final GuideGoController controller;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _agreed = true;
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _register() {
    if (!_agreed) return;
    widget.controller.updateProfile(
      name: _nameController.text.trim().isNotEmpty
          ? _nameController.text.trim()
          : widget.controller.userName,
      email: _emailController.text.trim().isNotEmpty
          ? _emailController.text.trim()
          : widget.controller.userEmail,
      location: widget.controller.userLocation,
    );
    widget.controller.go(AppScreen.home, clearHistory: true);
  }

  @override
  Widget build(BuildContext context) {
    return _AuthShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('START EXPLORING', style: AppText.eyebrow(size: 10)),
          const SizedBox(height: 8),
          Text('Create Your Account', style: AppText.heading(26)),
          const SizedBox(height: 4),
          Text(
            'Start discovering the hidden gems of Cantilan.',
            style: AppText.body(14, color: AppColors.muted, height: 1.5),
          ),
          const SizedBox(height: 18),
          _LabeledField(
            label: 'Full Name',
            hint: 'Your full name',
            controller: _nameController,
          ),
          const SizedBox(height: 10),
          _LabeledField(
            label: 'Email address',
            hint: 'traveler@email.com',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 10),
          const _LabeledField(
            label: 'Password',
            hint: 'Create a password',
            obscureText: true,
          ),
          const SizedBox(height: 10),
          const _LabeledField(
            label: 'Confirm Password',
            hint: 'Repeat password',
            obscureText: true,
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () => setState(() => _agreed = !_agreed),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  SizedBox(
                    width: 22,
                    height: 22,
                    child: Checkbox(
                      value: _agreed,
                      activeColor: AppColors.teal800,
                      onChanged: (v) => setState(() => _agreed = v ?? false),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: 'I agree to the ',
                        style: AppText.body(12, color: AppColors.muted),
                        children: [
                          TextSpan(
                            text: 'Terms and Conditions',
                            style: AppText.body(
                              12,
                              color: AppColors.teal800,
                              weight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          GuideButton(
            expand: true,
            onPressed: _agreed ? _register : null,
            child: const Text('Create Account'),
          ),
          const SizedBox(height: 20),
          Center(
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'Already have an account? ',
                  style: AppText.body(13, color: AppColors.muted),
                ),
                GestureDetector(
                  onTap: () => widget.controller.go(AppScreen.login),
                  child: Text(
                    'Log In',
                    style: AppText.body(
                      13,
                      color: AppColors.teal800,
                      weight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
