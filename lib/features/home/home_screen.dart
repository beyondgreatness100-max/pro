import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_strings.dart';
import '../../shared/providers/app_provider.dart';
import '../../shared/widgets/carousel_3d.dart';
import '../../shared/widgets/glass_card.dart';
import '../cashflow/cashflow_screen.dart';
import '../debts/debts_screen.dart';
import '../goals/goals_screen.dart';
import '../empire/empire_screen.dart';
import '../subscriptions/subscriptions_screen.dart';
import '../health/health_screen.dart';
import '../split/split_screen.dart';
import '../settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late PageController _pageController;
  bool _isMenuOpen = false;

  final List<CarouselPageInfo> _pages = const [
    CarouselPageInfo(
      id: 'cashflow',
      icon: '💰',
      title: 'Cash Flow',
      titleAr: 'الفلوس',
      accentColor: AppColors.primaryGreen,
    ),
    CarouselPageInfo(
      id: 'debts',
      icon: '🎯',
      title: 'Debt Crusher',
      titleAr: 'دعّاس الديون',
      accentColor: AppColors.accentRed,
    ),
    CarouselPageInfo(
      id: 'goals',
      icon: '🏦',
      title: 'Wealth Builder',
      titleAr: 'تحت البلاطة',
      accentColor: AppColors.accentBlue,
    ),
    CarouselPageInfo(
      id: 'empire',
      icon: '👑',
      title: 'Empire',
      titleAr: 'الإمبراطورية',
      accentColor: AppColors.accentPurple,
    ),
    CarouselPageInfo(
      id: 'subscriptions',
      icon: '🔄',
      title: 'Subscriptions',
      titleAr: 'الاشتراكات',
      accentColor: AppColors.accentOrange,
    ),
    CarouselPageInfo(
      id: 'health',
      icon: '❤️',
      title: 'Financial Health',
      titleAr: 'صحة الجيب',
      accentColor: AppColors.accentPink,
    ),
    CarouselPageInfo(
      id: 'split',
      icon: '💸',
      title: 'Split Costs',
      titleAr: 'فالها علينا',
      accentColor: AppColors.accentCyan,
    ),
    CarouselPageInfo(
      id: 'settings',
      icon: '⚙️',
      title: 'Settings',
      titleAr: 'الإعدادات',
      accentColor: AppColors.textMuted,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _getPageWidget(int index) {
    switch (index) {
      case 0:
        return const CashFlowScreen();
      case 1:
        return const DebtsScreen();
      case 2:
        return const GoalsScreen();
      case 3:
        return const EmpireScreen();
      case 4:
        return const SubscriptionsScreen();
      case 5:
        return const HealthScreen();
      case 6:
        return const SplitScreen();
      case 7:
        return const SettingsScreen();
      default:
        return const CashFlowScreen();
    }
  }

  void _toggleMenu() {
    HapticFeedback.lightImpact();
    setState(() => _isMenuOpen = !_isMenuOpen);
  }

  void _navigateToPage(int index) {
    final appProvider = context.read<AppProvider>();
    appProvider.setCurrentPageIndex(index);
    
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
    );
    
    if (_isMenuOpen) {
      setState(() => _isMenuOpen = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = context.watch<AppProvider>();
    final isArabic = appProvider.isArabic;
    final isCarouselMode = appProvider.isCarouselMode;
    final currentIndex = appProvider.currentPageIndex;
    final strings = L10n.of(isArabic);

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        body: Stack(
          children: [
            // Main content
            if (!isCarouselMode)
              PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _pages.length,
                itemBuilder: (context, index) => _getPageWidget(index),
              ),
            
            // 3D Carousel overlay
            if (isCarouselMode)
              Carousel3DNavigation(
                pages: _pages,
                currentIndex: currentIndex,
                isArabic: isArabic,
                onPageSelected: (index) {
                  _navigateToPage(index);
                  appProvider.setCarouselMode(false);
                },
                onClose: () => appProvider.setCarouselMode(false),
              ),
            
            // Floating menu
            if (!isCarouselMode) ...[
              // Menu overlay
              if (_isMenuOpen)
                GestureDetector(
                  onTap: _toggleMenu,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    color: Colors.black.withOpacity(0.5),
                  ),
                ),
              
              // Menu panel
              _buildFloatingMenu(isArabic, strings, currentIndex),
              
              // Carousel toggle button (bottom left)
              Positioned(
                bottom: MediaQuery.of(context).padding.bottom + 24,
                left: isArabic ? null : 20,
                right: isArabic ? 20 : null,
                child: CarouselToggleButton(
                  isCarouselOpen: isCarouselMode,
                  onTap: () => appProvider.toggleCarouselMode(),
                ),
              ),
              
              // Menu toggle button (bottom right)
              Positioned(
                bottom: MediaQuery.of(context).padding.bottom + 24,
                right: isArabic ? null : 20,
                left: isArabic ? 20 : null,
                child: _buildMenuButton(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingMenu(bool isArabic, AppStrings strings, int currentIndex) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      bottom: _isMenuOpen ? 0 : -500,
      left: 0,
      right: 0,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.bgDarkCard.withOpacity(0.95),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Handle
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.textMuted.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Menu header
                    Row(
                      children: [
                        Text(
                          isArabic ? 'القائمة' : 'Menu',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: _toggleMenu,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.glassDark,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.close_rounded,
                              color: AppColors.textPrimary,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    // Menu items grid
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        childAspectRatio: 0.85,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: _pages.length,
                      itemBuilder: (context, index) {
                        final page = _pages[index];
                        final isActive = index == currentIndex;
                        
                        return GestureDetector(
                          onTap: () => _navigateToPage(index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: isActive 
                                  ? page.accentColor.withOpacity(0.15)
                                  : AppColors.glassDark,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isActive 
                                    ? page.accentColor.withOpacity(0.5)
                                    : AppColors.glassBorder,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(page.icon, style: const TextStyle(fontSize: 28)),
                                const SizedBox(height: 6),
                                Text(
                                  isArabic ? page.titleAr : page.title,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: isActive 
                                        ? page.accentColor 
                                        : AppColors.textSecondary,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ).animate(delay: Duration(milliseconds: 50 * index))
                          .fadeIn()
                          .scale(begin: const Offset(0.8, 0.8));
                      },
                    ),
                    
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuButton() {
    return GestureDetector(
      onTap: _toggleMenu,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: _isMenuOpen 
                  ? AppColors.primaryGreen.withOpacity(0.2)
                  : Colors.black.withOpacity(0.4),
              shape: BoxShape.circle,
              border: Border.all(
                color: _isMenuOpen
                    ? AppColors.primaryGreen.withOpacity(0.5)
                    : Colors.white.withOpacity(0.15),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  _isMenuOpen ? Icons.close_rounded : Icons.menu_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
