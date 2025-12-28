// Debts Screen
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/providers/app_provider.dart';
import '../../shared/widgets/glass_card.dart';

class DebtsScreen extends StatelessWidget {
  const DebtsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = context.watch<AppProvider>();
    final isArabic = appProvider.isArabic;

    return _buildPlaceholder(
      context,
      icon: '🎯',
      titleEn: 'Debt Crusher',
      titleAr: 'دعّاس الديون',
      isArabic: isArabic,
    );
  }
}

Widget _buildPlaceholder(
  BuildContext context, {
  required String icon,
  required String titleEn,
  required String titleAr,
  required bool isArabic,
}) {
  return Scaffold(
    backgroundColor: AppColors.bgDark,
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isArabic ? titleAr : titleEn,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ).animate().fadeIn().slideX(begin: -0.1),
            const Spacer(),
            Center(
              child: Column(
                children: [
                  Text(icon, style: const TextStyle(fontSize: 80))
                      .animate()
                      .scale(duration: 600.ms, curve: Curves.elasticOut),
                  const SizedBox(height: 24),
                  GlassCard(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      isArabic ? 'قيد التطوير 🚧' : 'Coming Soon 🚧',
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ).animate().fadeIn(delay: 300.ms),
                ],
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    ),
  );
}
