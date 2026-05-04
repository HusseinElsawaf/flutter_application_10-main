import 'package:flutter/material.dart';
import 'complete_profile_screen.dart';
import '../../core/theme/app_colors.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  final email = TextEditingController();
  final pass = TextEditingController();
  final confirm = TextEditingController();

  bool obscure1 = true;
  bool obscure2 = true;
  bool loading = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    email.dispose();
    pass.dispose();
    confirm.dispose();
    super.dispose();
  }

  Future<void> signup() async {
    setState(() => loading = true);

    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (_, anim, __) => const CompleteProfileScreen(),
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

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),

                // Back
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryDark,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Join ChemAR and start learning chemistry",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),

                const SizedBox(height: 40),

                FadeTransition(
                  opacity: _fade,
                  child: SlideTransition(
                    position: _slide,
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.06),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: AppColors.neonBlue.withOpacity(0.2),
                        ),
                        boxShadow: [
                          AppColors.neonGlow(AppColors.neonPurple),
                        ],
                      ),
                      child: Column(
                        children: [
                          _field(email, "Email", Icons.email),
                          const SizedBox(height: 14),

                          _field(
                            pass,
                            "Password",
                            Icons.lock,
                            obscure: obscure1,
                            suffix: IconButton(
                              icon: Icon(
                                obscure1
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.white70,
                              ),
                              onPressed: () {
                                setState(() => obscure1 = !obscure1);
                              },
                            ),
                          ),

                          const SizedBox(height: 14),

                          _field(
                            confirm,
                            "Confirm Password",
                            Icons.lock_outline,
                            obscure: obscure2,
                            suffix: IconButton(
                              icon: Icon(
                                obscure2
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.white70,
                              ),
                              onPressed: () {
                                setState(() => obscure2 = !obscure2);
                              },
                            ),
                          ),

                          const SizedBox(height: 30),

                          GestureDetector(
                            onTap: loading ? null : signup,
                            child: Container(
                              height: 56,
                              decoration: BoxDecoration(
                                gradient: AppColors.primaryGradient,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  AppColors.neonGlow(AppColors.neonBlue),
                                ],
                              ),
                              child: Center(
                                child: loading
                                    ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                                    : const Text(
                                  "CREATE ACCOUNT",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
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
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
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
}