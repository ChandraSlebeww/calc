import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: AppColors.aquaAccent,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.calculate,
              color: Colors.white,
              size: 34,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Aqua Calculator',
            style: TextStyle(
              color: AppColors.primaryText,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'A modern, responsive, lightweight Flutter calculator app with persistent SQLite history, clean dark aqua UI, upper navbar navigation, and beginner-friendly modular architecture.',
            style: TextStyle(
              color: AppColors.secondaryText,
              fontSize: 16,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 28),
          const Divider(color: AppColors.surface, thickness: 1.5),
          const SizedBox(height: 16),
          _buildInfoRow('Version', '1.0.0'),
          const SizedBox(height: 12),
          _buildInfoRow('Technology Stack', 'Flutter, Dart, SQLite'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.secondaryText,
            fontSize: 16,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.primaryText,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
