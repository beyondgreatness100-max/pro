                  top: 0,
                  left: 0,
                  right: 0,
                  height: 1,
                  child: Container(
                    decoration = BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          isActive 
                              ? page.accentColor.withOpacity(0.6)
                              : Colors.white.withOpacity(0.3),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                
                // Card content
                Padding(
                  padding = const EdgeInsets.all(24),
                  child = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        children: [
                          Text(
                            page.icon,
                            style: TextStyle(
                              fontSize: isActive ? 42 : 36,
                            ),
                          ).animate(
                            onPlay: (c) => c.repeat(),
                          ).moveY(
                            begin: 0,
                            end: -4,
                            duration: 2.seconds,
                            curve: Curves.easeInOut,
                          ).then().moveY(
                            begin: -4,
                            end: 0,
                            duration: 2.seconds,
                            curve: Curves.easeInOut,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.isArabic ? page.titleAr : page.title,
                                  style: TextStyle(
                                    fontSize: isActive ? 18 : 16,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  widget.isArabic ? 'اضغط للفتح' : 'TAP TO OPEN',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white.withOpacity(0.5),
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      
                      const Spacer(),
                      
                      // Preview content placeholder
                      if (page.previewBuilder != null)
                        page.previewBuilder!()
                      else
                        _buildDefaultPreview(page, isActive),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDefaultPreview(CarouselPageInfo page, bool isActive) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMiniStat('--', widget.isArabic ? 'القيمة' : 'Value', page.accentColor),
              Container(width: 1, height: 40, color: Colors.white.withOpacity(0.1)),
              _buildMiniStat('--', widget.isArabic ? 'الحالة' : 'Status', page.accentColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStat(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.white.withOpacity(0.5),
          ),
        ),
      ],
    );
  }

  Widget _buildPageTitle(AppStrings strings) {
    final page = widget.pages[_currentIndex];
    return Column(
      children: [
        Text(
          widget.isArabic ? page.titleAr : page.title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: -0.5,
          ),
          textAlign: TextAlign.center,
        ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.2, end: 0),
        const SizedBox(height: 6),
        Text(
          strings.tapToOpen,
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withOpacity(0.5),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildNavigationDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        widget.pages.length,
        (index) => GestureDetector(
          onTap: () => _goToPage(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 5),
            width: index == _currentIndex ? 28 : 8,
            height: 8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: index == _currentIndex
                  ? widget.pages[_currentIndex].accentColor
                  : Colors.white.withOpacity(0.25),
              boxShadow: index == _currentIndex
                  ? [
                      BoxShadow(
                        color: widget.pages[_currentIndex].accentColor.withOpacity(0.5),
                        blurRadius: 10,
                      ),
                    ]
                  : null,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwipeHint(AppStrings strings) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('←', style: TextStyle(color: Colors.white38))
            .animate(onPlay: (c) => c.repeat())
            .moveX(begin: 0, end: -5, duration: 1.seconds)
            .then()
            .moveX(begin: -5, end: 0, duration: 1.seconds),
        const SizedBox(width: 12),
        Text(
          strings.swipeToNavigate,
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withOpacity(0.4),
          ),
        ),
        const SizedBox(width: 12),
        const Text('→', style: TextStyle(color: Colors.white38))
            .animate(onPlay: (c) => c.repeat())
            .moveX(begin: 0, end: 5, duration: 1.seconds)
            .then()
            .moveX(begin: 5, end: 0, duration: 1.seconds),
      ],
    );
  }

  Widget _buildCloseButton() {
    return GestureDetector(
      onTap: widget.onClose,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.15)),
            ),
            child: const Icon(
              Icons.close_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

/// Carousel Toggle Button
class CarouselToggleButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool isCarouselOpen;

  const CarouselToggleButton({
    super.key,
    required this.onTap,
    this.isCarouselOpen = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: isCarouselOpen 
                  ? AppColors.primaryGreen.withOpacity(0.2)
                  : Colors.black.withOpacity(0.4),
              shape: BoxShape.circle,
              border: Border.all(
                color: isCarouselOpen
                    ? AppColors.primaryGreen.withOpacity(0.5)
                    : Colors.white.withOpacity(0.15),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
                if (isCarouselOpen)
                  BoxShadow(
                    color: AppColors.primaryGreen.withOpacity(0.3),
                    blurRadius: 20,
                  ),
              ],
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: isCarouselOpen
                    ? const Icon(Icons.close_rounded, color: Colors.white, size: 24)
                    : const Text('🎠', style: TextStyle(fontSize: 22)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
