import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/providers/app_provider.dart';
import '../../shared/models/models.dart';
import '../home/home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _budgetController = TextEditingController();
  CurrencyModel _selectedCurrency = DefaultCurrencies.all[0];

  final List<OnboardingPage> _pages = [
    const OnboardingPage(
      icon: '🌍',
      titleEn: 'Choose Your Language',
      titleAr: 'اختر لغتك',
      subtitleEn: 'Select your preferred language',
      subtitleAr: 'اختر اللغة المفضلة',
      isLanguageSelection: true,
    ),
    const OnboardingPage(
      icon: '💰',
      titleEn: 'Track Your Money',
      titleAr: 'تابع فلوسك',
      subtitleEn: 'See where every penny goes',
      subtitleAr: 'شوف وين رايحة فلوسك وليش دايم مفلس آخر الشهر 😅',
    ),
    const OnboardingPage(
      icon: '🎯',
      titleEn: 'Crush Your Debts',
      titleAr: 'دعّس ديونك',
      subtitleEn: 'Pay off debts faster with smart strategies',
      subtitleAr: 'خلص من الديون قبل لا تخلص منك!',
    ),
    const OnboardingPage(
      icon: '🏦',
      titleEn: 'Build Wealth',
      titleAr: 'وفّر تحت البلاطة',
      subtitleEn: 'Save for your dreams and goals',
      subtitleAr: 'حط فلوس عشان الأيام الجاية',
    ),
    const OnboardingPage(
      icon: '👑',
      titleEn: 'Build Your Empire',
      titleAr: 'ابني إمبراطوريتك',
      subtitleEn: 'Track assets and grow your net worth',
      subtitleAr: 'تابع أملاكك وثروتك وصير من الأثرياء!',
    ),
    const OnboardingPage(
      icon: '👤',
      titleEn: "What's your name?",
      titleAr: 'شو اسمك؟',
      subtitleEn: 'So we can greet you properly',
      subtitleAr: 'عشان نناديك باسمك الحلو 😊',
      isNameInput: true,
    ),
    const OnboardingPage(
      icon: '💵',
      titleEn: 'Select Your Currency',
      titleAr: 'اختر عملتك',
      subtitleEn: 'Pick your local currency',
      subtitleAr: 'اختر العملة اللي تستخدمها',
      isCurrencySelection: true,
    ),
    const OnboardingPage(
      icon: '🚀',
      titleEn: "You're All Set!",
      titleAr: 'جاهز تنطلق!',
      subtitleEn: "Let's start managing your money",
      subtitleAr: 'يلا نبدأ نسيطر على الفلوس! 💪',
      isFinal: true,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  void _nextPage() {
    HapticFeedback.lightImpact();
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _previousPage() {
    HapticFeedback.lightImpact();
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _completeOnboarding() {
    HapticFeedback.mediumImpact();
    final appProvider = context.read<AppProvider>();
    
    if (_nameController.text.isNotEmpty) {
      appProvider.setUserName(_nameController.text);
    }
    
    appProvider.setCurrency(_selectedCurrency.code, _selectedCurrency.symbol);
    
    if (_budgetController.text.isNotEmpty) {
      appProvider.setMonthlyBudget(double.tryParse(_budgetController.text) ?? 0);
    }
    
    appProvider.setOnboardingCompleted();
    
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const HomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = context.watch<AppProvider>();
    final isArabic = appProvider.isArabic;
    final size = MediaQuery.of(context).size;

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        body: Stack(
          children: [
            // Animated background
            _buildBackground(size),
            
            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Progress indicator
                  _buildProgressIndicator(),
                  
                  // Pages
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() => _currentPage = index);
                      },
                      itemCount: _pages.length,
                      itemBuilder: (context, index) {
                        return _buildPage(_pages[index], isArabic, appProvider);
                      },
                    ),
                  ),
                  
                  // Navigation buttons
                  _buildNavigationButtons(isArabic),
                  
                  SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackground(Size size) {
    return Stack(
      children: [
        // Gradient orbs
        Positioned(
          top: size.height * 0.1,
          right: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primaryGreen.withOpacity(0.15),
                  Colors.transparent,
                ],
              ),
            ),
          ).animate(onPlay: (c) => c.repeat())
            .scale(begin: const Offset(1, 1), end: const Offset(1.2, 1.2), duration: 4.seconds)
            .then()
            .scale(begin: const Offset(1.2, 1.2), end: const Offset(1, 1), duration: 4.seconds),
        ),
        Positioned(
          bottom: size.height * 0.2,
          left: -50,
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.accentPurple.withOpacity(0.1),
                  Colors.transparent,
                ],
              ),
            ),
          ).animate(onPlay: (c) => c.repeat())
            .moveY(begin: 0, end: 20, duration: 5.seconds)
            .then()
            .moveY(begin: 20, end: 0, duration: 5.seconds),
        ),
      ],
    );
  }

  Widget _buildProgressIndicator() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: List.generate(
          _pages.length,
          (index) => Expanded(
            child: Container(
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: index <= _currentPage
                    ? AppColors.primaryGreen
                    : AppColors.bgDarkElevated,
              ),
            ).animate(target: index <= _currentPage ? 1 : 0)
              .scaleX(begin: 0, end: 1, duration: 300.ms),
          ),
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page, bool isArabic, AppProvider appProvider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          Text(
            page.icon,
            style: const TextStyle(fontSize: 80),
          ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
          
          const SizedBox(height: 40),
          
          // Title
          Text(
            isArabic ? page.titleAr : page.titleEn,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.3, end: 0),
          
          const SizedBox(height: 16),
          
          // Subtitle
          Text(
            isArabic ? page.subtitleAr : page.subtitleEn,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 200.ms, duration: 400.ms),
          
          const SizedBox(height: 48),
          
          // Special content
          if (page.isLanguageSelection) _buildLanguageSelection(appProvider),
          if (page.isNameInput) _buildNameInput(isArabic),
          if (page.isCurrencySelection) _buildCurrencySelection(isArabic),
          if (page.isFinal) _buildFinalAnimation(),
        ],
      ),
    );
  }

  Widget _buildLanguageSelection(AppProvider appProvider) {
    return Column(
      children: [
        _buildLanguageOption(
          '🇸🇦',
          'العربية',
          'لهجة خليجية مضحكة',
          appProvider.isArabic,
          () {
            HapticFeedback.selectionClick();
            appProvider.setLanguage(true);
          },
        ),
        const SizedBox(height: 16),
        _buildLanguageOption(
          '🇺🇸',
          'English',
          'Standard English',
          !appProvider.isArabic,
          () {
            HapticFeedback.selectionClick();
            appProvider.setLanguage(false);
          },
        ),
      ],
    ).animate().fadeIn(delay: 400.ms);
  }

  Widget _buildLanguageOption(
    String flag,
    String title,
    String subtitle,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected 
              ? AppColors.primaryGreen.withOpacity(0.15)
              : AppColors.glassDark,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected 
                ? AppColors.primaryGreen
                : AppColors.glassBorder,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 36)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.primaryGreen,
                size: 28,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildNameInput(bool isArabic) {
    return TextField(
      controller: _nameController,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: isArabic ? 'اكتب اسمك هنا...' : 'Enter your name...',
        hintStyle: const TextStyle(
          color: AppColors.textMuted,
          fontWeight: FontWeight.w400,
        ),
        filled: true,
        fillColor: AppColors.glassDark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: AppColors.glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: AppColors.glassBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: AppColors.primaryGreen, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      ),
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildCurrencySelection(bool isArabic) {
    return SizedBox(
      height: 200,
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 1.2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: DefaultCurrencies.all.length,
        itemBuilder: (context, index) {
          final currency = DefaultCurrencies.all[index];
          final isSelected = _selectedCurrency.code == currency.code;
          
          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _selectedCurrency = currency);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: isSelected 
                    ? AppColors.primaryGreen.withOpacity(0.15)
                    : AppColors.glassDark,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected 
                      ? AppColors.primaryGreen
                      : AppColors.glassBorder,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(currency.flag, style: const TextStyle(fontSize: 24)),
                  const SizedBox(height: 4),
                  Text(
                    currency.symbol,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isSelected 
                          ? AppColors.primaryGreen 
                          : AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    currency.code,
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ).animate().fadeIn(delay: 400.ms);
  }

  Widget _buildFinalAnimation() {
    return Column(
      children: [
        const Icon(
          Icons.check_circle_rounded,
          size: 80,
          color: AppColors.primaryGreen,
        ).animate()
          .scale(delay: 300.ms, duration: 500.ms, curve: Curves.elasticOut),
        const SizedBox(height: 24),
        Text(
          context.watch<AppProvider>().isArabic 
              ? '${_nameController.text.isNotEmpty ? _nameController.text : 'صديقنا'}, مستعد؟'
              : '${_nameController.text.isNotEmpty ? _nameController.text : 'Friend'}, ready?',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ).animate().fadeIn(delay: 600.ms),
      ],
    );
  }

  Widget _buildNavigationButtons(bool isArabic) {
    final page = _pages[_currentPage];
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        children: [
          if (_currentPage > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: _previousPage,
                child: Text(isArabic ? 'رجوع' : 'Back'),
              ),
            ),
          if (_currentPage > 0) const SizedBox(width: 16),
          Expanded(
            flex: _currentPage == 0 ? 1 : 2,
            child: ElevatedButton(
              onPressed: page.isFinal ? _completeOnboarding : _nextPage,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGreen,
                padding: const EdgeInsets.symmetric(vertical: 18),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    page.isFinal 
                        ? (isArabic ? 'يلا نبدأ! 🚀' : "Let's Go! 🚀")
                        : (isArabic ? 'التالي' : 'Next'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (!page.isFinal) ...[
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded, size: 20),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingPage {
  final String icon;
  final String titleEn;
  final String titleAr;
  final String subtitleEn;
  final String subtitleAr;
  final bool isLanguageSelection;
  final bool isNameInput;
  final bool isCurrencySelection;
  final bool isFinal;

  const OnboardingPage({
    required this.icon,
    required this.titleEn,
    required this.titleAr,
    required this.subtitleEn,
    required this.subtitleAr,
    this.isLanguageSelection = false,
    this.isNameInput = false,
    this.isCurrencySelection = false,
    this.isFinal = false,
  });
}
