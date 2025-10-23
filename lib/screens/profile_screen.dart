import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../widgets/local_profile_image_widget.dart';
import '../widgets/info_card_widget.dart';
import '../widgets/custom_button_widget.dart';
import '../widgets/social_media_icons_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: AppTextStyles.bodyMedium,
        ),
        backgroundColor: AppColors.cardBackground,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  
                  // Header dengan Profile Image
                  _buildProfileHeader(),
                  
                  const SizedBox(height: 30),
                  
                  // Info Cards
                  _buildInfoSection(),
                  
                  const SizedBox(height: 30),
                  
                  // Skills Section
                  _buildSkillsSection(),
                  
                  const SizedBox(height: 30),
                  
                  // Buttons Section
                  _buildButtonsSection(),
                  
                  const SizedBox(height: 30),
                  
                  // Social Media Icons
                  _buildSocialMediaSection(),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        const LocalProfileImageWidget(
          size: 150,
          assetPath: 'assets/images/profile.jpg', 
        ),
        const SizedBox(height: 20),
        Text(
          'Mochamad Ramadhan Alfikri',
          style: AppTextStyles.headerLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Programer',
          style: AppTextStyles.accent,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.cardBackground.withOpacity(0.5),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: AppColors.accentOrange.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Text(
            'Ingin menjadi programmer handal tapi enggan ngoding',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textLight.withOpacity(0.9),
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoSection() {
    return Column(
      children: [
        const InfoCardWidget(
          icon: Icons.school,
          title: 'Education',
          value: 'Mahasiswa Informatika',
        ),
        const InfoCardWidget(
          icon: Icons.location_on,
          title: 'Location',
          value: 'Indonesia',
        ),
        const InfoCardWidget(
          icon: Icons.cake,
          title: 'Age',
          value: '21 Years Old',
        ),
      ],
    );
  }

  Widget _buildSkillsSection() {
    final skills = ['Flutter', 'Dart', 'Firebase', 'Git', 'UI/UX Design'];
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground.withOpacity(0.3),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: AppColors.accentOrange.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.build,
                color: AppColors.iconPrimary,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                'Skills & Technologies',
                style: AppTextStyles.headerMedium.copyWith(fontSize: 20),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: skills.map((skill) => _buildSkillChip(skill)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accentOrange.withOpacity(0.2),
            AppColors.primaryBlue.withOpacity(0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.accentOrange.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Text(
        skill,
        style: AppTextStyles.bodySmall.copyWith(
          color: AppColors.textLight,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildButtonsSection() {
    return Column(
      children: [
        CustomButtonWidget(
          text: 'Klik aja',
          icon: Icons.download,
          onPressed: () => _showMessage('Heheheh'),
        ),
        Row(
          children: [
            Expanded(
              child: CustomButtonWidget(
                text: 'Portfolio',
                icon: Icons.work_outline,
                isSecondary: true,
                onPressed: () => _showMessage('Opening Portfolio... 💼'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomButtonWidget(
                text: 'Contact Me',
                icon: Icons.message,
                isSecondary: true,
                onPressed: () => _showMessage('Let\'s connect! 📱'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialMediaSection() {
    return Column(
      children: [
        Text(
          'Connect With Me',
          style: AppTextStyles.headerMedium.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 16),
        SocialMediaIconsWidget(
          onGithubPressed: () => _showMessage('Opening GitHub Profile 🚀'),
          onLinkedInPressed: () => _showMessage('Connecting on LinkedIn 💼'),
          onInstagramPressed: () => _showMessage('Follow me on Instagram 📸'),
          onEmailPressed: () => _showMessage('Email: Ramadhan@Contoh.com 📧'),
        ),
      ],
    );
  }
}