import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Main App Provider - Manages global app state
class AppProvider extends ChangeNotifier {
  // State
  bool _isArabic = false;
  bool _isDarkMode = true;
  bool _hasCompletedOnboarding = false;
  String _userName = '';
  String _currencyCode = 'USD';
  String _currencySymbol = '\$';
  double _monthlyBudget = 0;
  int _currentPageIndex = 0;
  bool _isCarouselMode = false;
  
  // Getters
  bool get isArabic => _isArabic;
  bool get isDarkMode => _isDarkMode;
  bool get hasCompletedOnboarding => _hasCompletedOnboarding;
  String get userName => _userName;
  String get currencyCode => _currencyCode;
  String get currencySymbol => _currencySymbol;
  double get monthlyBudget => _monthlyBudget;
  int get currentPageIndex => _currentPageIndex;
  bool get isCarouselMode => _isCarouselMode;
  
  Locale get locale => _isArabic ? const Locale('ar') : const Locale('en');
  TextDirection get textDirection => _isArabic ? TextDirection.rtl : TextDirection.ltr;
  
  AppProvider() {
    _loadPreferences();
  }
  
  /// Load saved preferences
  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    
    _isArabic = prefs.getBool('isArabic') ?? false;
    _isDarkMode = prefs.getBool('isDarkMode') ?? true;
    _hasCompletedOnboarding = prefs.getBool('hasCompletedOnboarding') ?? false;
    _userName = prefs.getString('userName') ?? '';
    _currencyCode = prefs.getString('currencyCode') ?? 'USD';
    _currencySymbol = prefs.getString('currencySymbol') ?? '\$';
    _monthlyBudget = prefs.getDouble('monthlyBudget') ?? 0;
    
    notifyListeners();
  }
  
  /// Save preferences
  Future<void> _savePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.setBool('isArabic', _isArabic);
    await prefs.setBool('isDarkMode', _isDarkMode);
    await prefs.setBool('hasCompletedOnboarding', _hasCompletedOnboarding);
    await prefs.setString('userName', _userName);
    await prefs.setString('currencyCode', _currencyCode);
    await prefs.setString('currencySymbol', _currencySymbol);
    await prefs.setDouble('monthlyBudget', _monthlyBudget);
  }
  
  // Setters
  void setLanguage(bool isArabic) {
    _isArabic = isArabic;
    _savePreferences();
    notifyListeners();
  }
  
  void toggleLanguage() {
    _isArabic = !_isArabic;
    _savePreferences();
    notifyListeners();
  }
  
  void setDarkMode(bool isDark) {
    _isDarkMode = isDark;
    _savePreferences();
    notifyListeners();
  }
  
  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    _savePreferences();
    notifyListeners();
  }
  
  void setOnboardingCompleted() {
    _hasCompletedOnboarding = true;
    _savePreferences();
    notifyListeners();
  }
  
  void setUserName(String name) {
    _userName = name;
    _savePreferences();
    notifyListeners();
  }
  
  void setCurrency(String code, String symbol) {
    _currencyCode = code;
    _currencySymbol = symbol;
    _savePreferences();
    notifyListeners();
  }
  
  void setMonthlyBudget(double budget) {
    _monthlyBudget = budget;
    _savePreferences();
    notifyListeners();
  }
  
  void setCurrentPageIndex(int index) {
    _currentPageIndex = index;
    notifyListeners();
  }
  
  void toggleCarouselMode() {
    _isCarouselMode = !_isCarouselMode;
    notifyListeners();
  }
  
  void setCarouselMode(bool enabled) {
    _isCarouselMode = enabled;
    notifyListeners();
  }
  
  /// Format currency amount
  String formatCurrency(double amount) {
    final formatted = amount.toStringAsFixed(2);
    if (_isArabic) {
      return '$formatted $_currencySymbol';
    }
    return '$_currencySymbol$formatted';
  }
  
  /// Get greeting based on time
  String getGreeting() {
    final hour = DateTime.now().hour;
    if (_isArabic) {
      if (hour < 12) return 'صباح الخير';
      if (hour < 17) return 'مساء النور';
      if (hour < 21) return 'مساء الخير';
      return 'مساء الخير';
    } else {
      if (hour < 12) return 'Good morning';
      if (hour < 17) return 'Good afternoon';
      if (hour < 21) return 'Good evening';
      return 'Good night';
    }
  }
  
  /// Reset all data
  Future<void> resetAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    
    _isArabic = false;
    _isDarkMode = true;
    _hasCompletedOnboarding = false;
    _userName = '';
    _currencyCode = 'USD';
    _currencySymbol = '\$';
    _monthlyBudget = 0;
    _currentPageIndex = 0;
    _isCarouselMode = false;
    
    notifyListeners();
  }
}
