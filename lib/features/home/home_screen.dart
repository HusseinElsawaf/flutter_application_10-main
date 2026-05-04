import 'dart:ui';
import 'package:flutter/material.dart';

import '../home/home_tab.dart';
import '../profile/profile_tab.dart';
import '../wishlist/wishlist_tab.dart';
import '../../core/theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  int index = 0;

  late AnimationController _controller;
  late Animation<double> _fade;

  final pages = const [
    HomeTab(),
    WishlistTab(),
    ProfileTab(),
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void changeTab(int i) {
    setState(() => index = i);
    _controller.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: FadeTransition(
        opacity: _fade,
        child: pages[index],
      ),

      // Floating Glass Bottom Bar (Neon Style)
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 18, left: 18, right: 18),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              height: 72,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: AppColors.neonBlue.withOpacity(0.2),
                ),
                boxShadow: [
                  AppColors.neonGlow(AppColors.neonPurple),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _item(Icons.home_rounded, "Home", 0),
                  _item(Icons.favorite_rounded, "Wish", 1),
                  _item(Icons.person_rounded, "Profile", 2),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(IconData icon, String label, int i) {
    bool active = index == i;

    return GestureDetector(
      onTap: () => changeTab(i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: active
              ? AppColors.neonBlue.withOpacity(0.15)
              : Colors.transparent,
          boxShadow: active
              ? [
            AppColors.neonGlow(AppColors.neonBlue),
          ]
              : [],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: active ? AppColors.neonBlue : Colors.white60,
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: active ? AppColors.neonBlue : Colors.white60,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
      ),
    );
  }
}