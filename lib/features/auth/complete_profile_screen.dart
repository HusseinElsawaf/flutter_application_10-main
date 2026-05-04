import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../home/home_screen.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() =>
      _CompleteProfileScreenState();
}

class _CompleteProfileScreenState
    extends State<CompleteProfileScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _countryController = TextEditingController();
  final _dobController = TextEditingController();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutExpo,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();

    _nameController.dispose();
    _mobileController.dispose();
    _countryController.dispose();
    _dobController.dispose();

    super.dispose();
  }

  Future<void> _finish() async {
    setState(() => _isLoading = true);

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
              scale: Tween<double>(
                begin: 1.1,
                end: 1,
              ).animate(
                CurvedAnimation(
                  parent: anim,
                  curve: Curves.easeOutExpo,
                ),
              ),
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
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.backgroundGradient,
            ),
          ),

          // Neon Glow Top
          Positioned(
            top: -100,
            left: -60,
            child: _glowCircle(
              AppColors.neonBlue,
              220,
            ),
          ),

          // Neon Glow Bottom
          Positioned(
            bottom: -120,
            right: -80,
            child: _glowCircle(
              AppColors.neonPink,
              260,
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // AppBar
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(
                              sigmaX: 15,
                              sigmaY: 15,
                            ),
                            child: Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color:
                                  Colors.white.withOpacity(0.08),
                                ),
                                boxShadow: [
                                  AppColors.softGlow(
                                    AppColors.neonBlue,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    physics:
                    const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                    ),
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: SlideTransition(
                        position: _slideAnim,
                        child: Column(
                          children: [
                            const SizedBox(height: 10),

                            // Avatar
                            Stack(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient:
                                    AppColors.primaryGradient,
                                    boxShadow: [
                                      AppColors.neonGlow(
                                        AppColors.neonBlue,
                                      ),
                                    ],
                                  ),
                                  child: Container(
                                    width: 115,
                                    height: 115,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.surface,
                                      border: Border.all(
                                        color: Colors.white
                                            .withOpacity(0.08),
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.person_rounded,
                                      size: 60,
                                      color:
                                      AppColors.neonBlue,
                                    ),
                                  ),
                                ),

                                Positioned(
                                  bottom: 4,
                                  right: 4,
                                  child: Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      gradient: AppColors
                                          .primaryGradient,
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        AppColors.neonGlow(
                                          AppColors.neonPink,
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.camera_alt_rounded,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 30),

                            const Text(
                              "Complete Profile",
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                                letterSpacing: 1,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              "Build your chemistry identity",
                              style: TextStyle(
                                color: Colors.white
                                    .withOpacity(0.55),
                                fontSize: 14,
                              ),
                            ),

                            const SizedBox(height: 35),

                            // Glass Card
                            ClipRRect(
                              borderRadius:
                              BorderRadius.circular(30),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(
                                  sigmaX: 20,
                                  sigmaY: 20,
                                ),
                                child: Container(
                                  padding:
                                  const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: Colors.white
                                        .withOpacity(0.05),
                                    borderRadius:
                                    BorderRadius.circular(
                                        30),
                                    border: Border.all(
                                      color: Colors.white
                                          .withOpacity(0.08),
                                    ),
                                    boxShadow: [
                                      AppColors.neonGlow(
                                        AppColors.neonPurple,
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      _buildField(
                                        controller:
                                        _nameController,
                                        hint: "Full Name",
                                        icon: Icons.person,
                                      ),

                                      const SizedBox(height: 18),

                                      _buildField(
                                        controller:
                                        _mobileController,
                                        hint: "Phone Number",
                                        icon: Icons.phone,
                                        keyboardType:
                                        TextInputType
                                            .phone,
                                      ),

                                      const SizedBox(height: 18),

                                      _buildField(
                                        controller:
                                        _countryController,
                                        hint: "Country",
                                        icon: Icons.flag,
                                      ),

                                      const SizedBox(height: 18),

                                      _buildField(
                                        controller:
                                        _dobController,
                                        hint:
                                        "Date Of Birth",
                                        icon:
                                        Icons.calendar_month,
                                        keyboardType:
                                        TextInputType
                                            .datetime,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 35),

                            // Finish Button
                            GestureDetector(
                              onTap:
                              _isLoading ? null : _finish,
                              child: AnimatedContainer(
                                duration: const Duration(
                                  milliseconds: 250,
                                ),
                                width: double.infinity,
                                height: 60,
                                decoration: BoxDecoration(
                                  gradient: AppColors
                                      .primaryGradient,
                                  borderRadius:
                                  BorderRadius.circular(
                                      20),
                                  boxShadow: [
                                    AppColors.neonGlow(
                                      AppColors.neonPink,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: _isLoading
                                      ? const SizedBox(
                                    width: 26,
                                    height: 26,
                                    child:
                                    CircularProgressIndicator(
                                      color:
                                      Colors.white,
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                      : const Text(
                                    "ENTER THE LAB",
                                    style: TextStyle(
                                      color:
                                      Colors.white,
                                      fontSize: 17,
                                      fontWeight:
                                      FontWeight
                                          .w800,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 45),
                          ],
                        ),
                      ),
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

  Widget _buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType =
        TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color:
          AppColors.neonBlue.withOpacity(0.25),
        ),
        boxShadow: [
          AppColors.softGlow(
            AppColors.neonBlue,
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color:
            Colors.white.withOpacity(0.45),
          ),
          prefixIcon: Icon(
            icon,
            color: AppColors.neonBlue,
          ),
          border: InputBorder.none,
          contentPadding:
          const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 18,
          ),
        ),
      ),
    );
  }

  Widget _glowCircle(
      Color color,
      double size,
      ) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.18),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.5),
            blurRadius: 120,
            spreadRadius: 30,
          ),
        ],
      ),
    );
  }
}