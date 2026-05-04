import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen>
    with SingleTickerProviderStateMixin {
  int? expandedIndex;

  final List<Map<String, String>> faqs = const [
    {
      "q": "How do I scan a QR code?",
      "a": "Go to Home screen and tap Scan QR button, then point camera at code."
    },
    {
      "q": "Is internet required?",
      "a": "Internet is required for login and downloading AR data."
    },
    {
      "q": "Does the app work offline?",
      "a": "Some features work offline, but AR content needs internet."
    },
    {
      "q": "How do I reset my password?",
      "a": "Go to Settings → Change Password and update your credentials."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("FAQ"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          final item = faqs[index];
          final isOpen = expandedIndex == index;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                )
              ],
            ),
            child: Column(
              children: [
                ListTile(
                  title: Text(
                    item["q"]!,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: Icon(
                    isOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: AppColors.primary,
                  ),
                  onTap: () {
                    setState(() {
                      expandedIndex = isOpen ? null : index;
                    });
                  },
                ),

                /// Answer
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Text(
                      item["a"]!,
                      style: const TextStyle(
                        color: AppColors.grey,
                        height: 1.5,
                      ),
                    ),
                  ),
                  crossFadeState: isOpen
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 250),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}