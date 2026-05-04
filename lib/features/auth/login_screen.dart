import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'signup_screen.dart';
import '../home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _buttonController;

  late Animation<double> _fade;
  late Animation<Offset> _slide;
  late Animation<double> _scaleBtn;

  final email = TextEditingController();
  final pass = TextEditingController();

  bool obscure = true;
  bool loading = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    );

    _buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.6),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutExpo,
      ),
    );

    _scaleBtn = Tween<double>(begin: 1, end: 0.92).animate(
      CurvedAnimation(
        parent: _buttonController,
        curve: Curves.easeInOut,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _buttonController.dispose();
    email.dispose();
    pass.dispose();
    super.dispose();
  }

  Future<void> login() async {
    await _buttonController.forward();
    await _buttonController.reverse();

    setState(() => loading = true);

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (_, anim, __) => const HomeScreen(),
        transitionsBuilder: (_, anim, __, child) {
          return FadeTransition(
            opacity: anim,
            child: ScaleTransition(
              scale: Tween<double>(begin: 1.1, end: 1)
                  .animate(CurvedAnimation(
                parent: anim,
                curve: Curves.easeOutExpo,
              )),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.backgroundGradient,
            ),
          ),

          // Glow Effects
          Positioned(
            top: -100,
            left: -60,
            child: _glow(AppColors.neonBlue, 220),
          ),
          Positioned(
            bottom: -120,
            right: -80,
            child: _glow(AppColors.neonPink, 260),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 60),

                  // Logo
                  Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppColors.primaryGradient,
                      boxShadow: [
                        AppColors.neonGlow(AppColors.neonBlue),
                      ],
                    ),
                    child: const Icon(
                      Icons.science_rounded,
                      color: Colors.white,
                      size: 55,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "ChemAR",
                    style: TextStyle(
                      color: AppColors.neonBlue,
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "Welcome back to the lab",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Glass Card
                  SlideTransition(
                    position: _slide,
                    child: FadeTransition(
                      opacity: _fade,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 20,
                            sigmaY: 20,
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(26),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.08),
                              ),
                              boxShadow: [
                                AppColors.neonGlow(
                                    AppColors.neonPurple),
                              ],
                            ),
                            child: Column(
                              children: [
                                _field(email, "Email", Icons.email),
                                const SizedBox(height: 16),
                                _field(
                                  pass,
                                  "Password",
                                  Icons.lock,
                                  obscure: obscure,
                                  suffix: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        obscure = !obscure;
                                      });
                                    },
                                    icon: Icon(
                                      obscure
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color: Colors.white70,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 30),

                                ScaleTransition(
                                  scale: _scaleBtn,
                                  child: GestureDetector(
                                    onTap: loading ? null : login,
                                    child: Container(
                                      height: 58,
                                      decoration: BoxDecoration(
                                        gradient:
                                        AppColors.primaryGradient,
                                        borderRadius:
                                        BorderRadius.circular(18),
                                        boxShadow: [
                                          AppColors.neonGlow(
                                              AppColors.neonPink),
                                        ],
                                      ),
                                      child: Center(
                                        child: loading
                                            ? const CircularProgressIndicator(
                                          color: Colors.white,
                                        )
                                            : const Text(
                                          "ENTER LAB",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight:
                                            FontWeight.w800,
                                            letterSpacing: 2,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 20),

                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                        const SignupScreen(),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "Create Account",
                                    style: TextStyle(
                                      color: AppColors.neonBlue,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(
      TextEditingController c,
      String hint,
      IconData icon, {
        bool obscure = false,
        Widget? suffix,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.neonBlue.withOpacity(0.25),
        ),
      ),
      child: TextField(
        controller: c,
        obscureText: obscure,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.white.withOpacity(0.4),
          ),
          prefixIcon: Icon(icon, color: AppColors.neonBlue),
          suffixIcon: suffix,
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _glow(Color c, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: c.withOpacity(0.2),
        boxShadow: [
          BoxShadow(
            color: c.withOpacity(0.5),
            blurRadius: 120,
            spreadRadius: 30,
          ),
        ],
      ),
    );
  }
}