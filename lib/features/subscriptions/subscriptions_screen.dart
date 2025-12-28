import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/providers/app_provider.dart';
import '../../shared/widgets/glass_card.dart';

class SubscriptionsScreen extends StatelessWidget {
  const SubscriptionsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final isArabic = context.watch<AppProvider>().isArabic;
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🔄', style: TextStyle(fontSize: 80)).animate().scale(curve: Curves.elasticOut),
              const SizedBox(height: 24),
              Text(isArabic ? 'الاشتراكات' : 'Subscriptions', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
              const SizedBox(height: 16),
              GlassCard(padding: const EdgeInsets.all(20), child: Text(isArabic ? 'قيد التطوير 🚧' : 'Coming Soon 🚧', style: const TextStyle(color: AppColors.textSecondary))),
            ],
          ),
        ),
      ),
    );
  }
}
