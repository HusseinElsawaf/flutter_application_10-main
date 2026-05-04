import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab>
    with SingleTickerProviderStateMixin {
  bool _isEditing = false;

  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  final TextEditingController nameController =
  TextEditingController(text: "Ahmed Ali");
  final TextEditingController usernameController =
  TextEditingController(text: "ahmed_ar");
  final TextEditingController emailController =
  TextEditingController(text: "ahmed@example.com");
  final TextEditingController mobileController =
  TextEditingController(text: "+20 123 456 789");
  final TextEditingController locationController =
  TextEditingController(text: "Cairo, Egypt");

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _glassCard(Widget child) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _infoTile(String label, String value, IconData icon) {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withOpacity(0.2),
                AppColors.primary.withOpacity(0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(fontSize: 12, color: AppColors.grey)),
            const SizedBox(height: 3),
            Text(value,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }

  InputDecoration _dec(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: AppColors.primary),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _buildHeader() {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(begin: 0.0, end: 1.0),
      builder: (context, double value, child) {
        return Opacity(
          opacity: value,
          child: Transform.scale(
            scale: 0.8 + (value * 0.2),
            child: child,
          ),
        );
      },
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppColors.primaryGradient,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: const CircleAvatar(
              radius: 55,
              backgroundColor: Colors.transparent,
              child: Icon(Icons.person, size: 65, color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            nameController.text,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "ChemAR User",
            style: TextStyle(color: AppColors.grey),
          ),
        ],
      ),
    );
  }

  Widget _viewMode() {
    return Column(
      children: [
        _glassCard(_infoTile("Full Name", nameController.text, Icons.person)),
        _glassCard(_infoTile("Username", usernameController.text, Icons.alternate_email)),
        _glassCard(_infoTile("Email", emailController.text, Icons.email)),
        _glassCard(_infoTile("Phone", mobileController.text, Icons.phone)),
        _glassCard(_infoTile("Location", locationController.text, Icons.location_on)),
      ],
    );
  }

  Widget _editMode() {
    return Column(
      children: [
        _glassCard(TextFormField(
          controller: nameController,
          decoration: _dec("Full Name", Icons.person),
        )),
        _glassCard(TextFormField(
          controller: usernameController,
          decoration: _dec("Username", Icons.alternate_email),
        )),
        _glassCard(TextFormField(
          controller: emailController,
          decoration: _dec("Email", Icons.email),
        )),
        _glassCard(TextFormField(
          controller: mobileController,
          decoration: _dec("Phone", Icons.phone),
        )),
        _glassCard(TextFormField(
          controller: locationController,
          decoration: _dec("Location", Icons.location_on),
        )),
        const SizedBox(height: 10),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {
              setState(() => _isEditing = false);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Profile Updated")),
              );
            },
            child: const Text("Save Changes"),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        actions: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: IconButton(
              key: ValueKey(_isEditing),
              icon: Icon(_isEditing ? Icons.close : Icons.edit),
              onPressed: () => setState(() => _isEditing = !_isEditing),
            ),
          )
        ],
      ),
      body: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 25),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: _isEditing ? _editMode() : _viewMode(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}