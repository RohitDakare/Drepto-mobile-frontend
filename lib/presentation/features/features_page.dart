import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class FeaturesPage extends StatelessWidget {
  const FeaturesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: Text(
          'Our Features',
          style: GoogleFonts.poppins(
              color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  _buildFeatureItem(
                    icon: Icons.search,
                    title: 'Find Doctors',
                    description:
                        'Search for specialists near you and book appointments instantly.',
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 24),
                  _buildFeatureItem(
                    icon: Icons.medication,
                    title: 'Order Medicines',
                    description:
                        'Get medicines delivered to your doorstep from trusted pharmacies.',
                    color: Colors.green,
                  ),
                  const SizedBox(height: 24),
                  _buildFeatureItem(
                    icon: Icons.science,
                    title: 'Lab Tests',
                    description:
                        'Book diagnostic tests and get reports online without leaving home.',
                    color: Colors.purple,
                  ),
                  const SizedBox(height: 24),
                  _buildFeatureItem(
                    icon: Icons.local_hospital,
                    title: 'Nursing Care',
                    description:
                        'Professional nursing services available at your home.',
                    color: Colors.pink,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppColors.shadowSmall,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
