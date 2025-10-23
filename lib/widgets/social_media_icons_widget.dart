import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class SocialMediaIconsWidget extends StatelessWidget {
  final VoidCallback? onGithubPressed;
  final VoidCallback? onLinkedInPressed;
  final VoidCallback? onInstagramPressed;
  final VoidCallback? onEmailPressed;

  const SocialMediaIconsWidget({
    super.key,
    this.onGithubPressed,
    this.onLinkedInPressed,
    this.onInstagramPressed,
    this.onEmailPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildSocialIcon(
          Icons.code,
          'GitHub',
          onGithubPressed,
          AppColors.iconSecondary,
        ),
        _buildSocialIcon(
          Icons.business,
          'LinkedIn',
          onLinkedInPressed,
          const Color(0xFF0077B5),
        ),
        _buildSocialIcon(
          Icons.photo_camera,
          'Instagram',
          onInstagramPressed,
          const Color(0xFFE4405F),
        ),
        _buildSocialIcon(
          Icons.email,
          'Email',
          onEmailPressed,
          AppColors.accentOrange,
        ),
      ],
    );
  }

  Widget _buildSocialIcon(
    IconData icon,
    String tooltip,
    VoidCallback? onPressed,
    Color color,
  ) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.cardBackground.withOpacity(0.5),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: color,
          size: 28,
        ),
        tooltip: tooltip,
      ),
    );
  }
}