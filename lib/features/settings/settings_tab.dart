import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../extra_screens/help_centre_screen.dart';
import '../extra_screens/contact_us_screen.dart';
import '../extra_screens/terms_conditions_screen.dart';
import '../extra_screens/privacy_policy_screen.dart';
import 'change_password_screen.dart';
import '../extra_screens/about_app_screen.dart';
import '../extra_screens/faq_screen.dart';
import '../auth/login_signup_screen.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  Widget item(
      BuildContext context, {
        required String title,
        required IconData icon,
        required Widget screen,
        bool danger = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        ),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 4),
              )
            ],
          ),
          child: Row(
            children: [
              Icon(icon, color: danger ? Colors.red : AppColors.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: danger ? Colors.red : AppColors.black,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 14),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),

          item(context,
              title: "Help Centre",
              icon: Icons.help_outline,
              screen: const HelpCentreScreen()),

          item(context,
              title: "Contact Us",
              icon: Icons.contact_mail,
              screen: const ContactUsScreen()),

          item(context,
              title: "Terms & Conditions",
              icon: Icons.description,
              screen: const TermsConditionsScreen()),

          item(context,
              title: "Privacy Policy",
              icon: Icons.privacy_tip,
              screen: const PrivacyPolicyScreen()),

          item(context,
              title: "Change Password",
              icon: Icons.lock,
              screen: const ChangePasswordScreen()),

          item(context,
              title: "About App",
              icon: Icons.info_outline,
              screen: const AboutAppScreen()),

          item(context,
              title: "FAQ",
              icon: Icons.question_answer,
              screen: const FAQScreen()),

          const SizedBox(height: 20),

          item(context,
              title: "Log out",
              icon: Icons.logout,
              screen: const LoginSignupScreen(),
              danger: true),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}