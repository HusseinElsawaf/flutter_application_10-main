import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../features/extra_screens/help_centre_screen.dart';
import '../../features/extra_screens/contact_us_screen.dart';
import '../../features/extra_screens/terms_conditions_screen.dart';
import '../../features/extra_screens/privacy_policy_screen.dart';
import '../../features/settings/change_password_screen.dart';
import '../../features/extra_screens/about_app_screen.dart';
import '../../features/extra_screens/faq_screen.dart';
import '../../features/auth/login_signup_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  /// ويدجت لبناء قسم (Section) داخل الـ Drawer
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: AppColors.grey.withOpacity(0.7),
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  /// ويدجت لبناء عنصر (Item) داخل القائمة
  Widget _buildDrawerItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Widget screen,
    Color? color,
    bool isLogout = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.primary, size: 22),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? AppColors.black,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: isLogout ? null : const Icon(Icons.chevron_right, size: 18, color: AppColors.grey),
      onTap: () {
        Navigator.pop(context); // إغلاق الـ Drawer أولاً
        
        if (isLogout) {
          // عند تسجيل الخروج، نحذف كل المسارات ونعود للبداية
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => screen),
            (route) => false,
          );
        } else {
          // عند فتح صفحة فرعية، نستخدم push العادي ليظهر سهم الرجوع (Back Button)
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          /// 🎨 Drawer Header مع تدرج لوني وصورة بروفايل
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, Color(0xFF9F67FF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(topRight: Radius.circular(30)),
            ),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 45, color: AppColors.primary),
            ),
            accountName: const Text(
              "Ahmed Ali",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            accountEmail: const Text(
              "ahmed@example.com",
              style: TextStyle(color: Colors.white70),
            ),
          ),

          /// 📋 قائمة العناصر المنظمة
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildSectionHeader("Account Settings"),
                _buildDrawerItem(
                  context,
                  title: "Change Password",
                  icon: Icons.lock_outline,
                  screen: const ChangePasswordScreen(),
                ),

                const Divider(indent: 16, endIndent: 16),
                _buildSectionHeader("Support & Help"),
                _buildDrawerItem(
                  context,
                  title: "Help & FAQ",
                  icon: Icons.help_outline,
                  screen: const HelpCentreScreen(),
                ),
                _buildDrawerItem(
                  context,
                  title: "Contact Us",
                  icon: Icons.contact_support_outlined,
                  screen: const ContactUsScreen(),
                ),

                const Divider(indent: 16, endIndent: 16),
                _buildSectionHeader("Legal & About"),
                _buildDrawerItem(
                  context,
                  title: "Privacy Policy",
                  icon: Icons.privacy_tip_outlined,
                  screen: const PrivacyPolicyScreen(),
                ),
                _buildDrawerItem(
                  context,
                  title: "Terms & Conditions",
                  icon: Icons.description_outlined,
                  screen: const TermsConditionsScreen(),
                ),
                _buildDrawerItem(
                  context,
                  title: "About App",
                  icon: Icons.info_outline,
                  screen: const AboutAppScreen(),
                ),

                const SizedBox(height: 20),
                _buildDrawerItem(
                  context,
                  title: "Log out",
                  icon: Icons.logout,
                  color: Colors.redAccent,
                  screen: const LoginSignupScreen(),
                  isLogout: true,
                ),
              ],
            ),
          ),

          /// 🏷 رقم الإصدار في الأسفل
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Version 1.0.0",
              style: TextStyle(color: AppColors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
