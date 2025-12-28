/// Funny Arabic Translations - ترجمة عربية مضحكة
/// Gulf dialect with humor - لهجة خليجية مع طرافة
library;

class AppStrings {
  final bool isArabic;
  
  AppStrings({this.isArabic = false});
  
  // App Name
  String get appName => isArabic ? 'فلوسك تحت السيطرة 💰' : 'CashFlow Pro';
  String get appTagline => isArabic ? 'رفيقك المالي اللي ما يطقك' : 'Your personal finance companion';
  
  // Onboarding
  String get welcomeTitle => isArabic ? 'هلا والله! 👋' : 'Welcome!';
  String get welcomeSubtitle => isArabic ? 'جاهز تسيطر على فلوسك؟' : 'Ready to master your money?';
  
  String get selectLanguage => isArabic ? 'اختر لغتك' : 'Select Language';
  String get arabicFunny => 'العربية 🇸🇦';
  String get english => 'English 🇺🇸';
  
  String get onboarding1Title => isArabic ? 'تابع فلوسك 💸' : 'Track Your Money';
  String get onboarding1Desc => isArabic 
      ? 'شوف وين رايحة فلوسك وليش دايم مفلس آخر الشهر 😅' 
      : 'See where your money goes and why you\'re always broke';
  
  String get onboarding2Title => isArabic ? 'دعّس ديونك 🎯' : 'Crush Your Debts';
  String get onboarding2Desc => isArabic 
      ? 'خلص من الديون قبل لا تخلص منك!' 
      : 'Pay off debts before they destroy you!';
  
  String get onboarding3Title => isArabic ? 'وفّر للمستقبل 🏦' : 'Save for Tomorrow';
  String get onboarding3Desc => isArabic 
      ? 'حط فلوس تحت البلاطة عشان الأيام الجاية' 
      : 'Build your savings for what matters';
  
  String get onboarding4Title => isArabic ? 'ابني إمبراطورية 👑' : 'Build Your Empire';
  String get onboarding4Desc => isArabic 
      ? 'تابع أملاكك وثروتك وصير من الأثرياء!' 
      : 'Track your assets and become wealthy!';
  
  String get getStarted => isArabic ? 'يلا نبدأ! 🚀' : 'Let\'s Go!';
  String get next => isArabic ? 'التالي' : 'Next';
  String get skip => isArabic ? 'تخطى' : 'Skip';
  String get back => isArabic ? 'رجوع' : 'Back';
  
  String get enterName => isArabic ? 'شو اسمك؟' : 'What\'s your name?';
  String get namePlaceholder => isArabic ? 'اكتب اسمك هنا...' : 'Enter your name...';
  String get nameHint => isArabic ? 'عشان نناديك باسمك الحلو 😊' : 'So we can greet you properly';
  
  String get setBudget => isArabic ? 'كم ميزانيتك الشهرية؟ 💵' : 'What\'s your monthly budget?';
  String get budgetHint => isArabic ? 'كم تصرف بالشهر تقريباً؟' : 'How much do you spend monthly?';
  
  String get selectCurrency => isArabic ? 'اختر عملتك 💱' : 'Select Currency';
  
  // Navigation
  String get cashflow => isArabic ? 'الفلوس' : 'Cash Flow';
  String get cashflowFull => isArabic ? 'الفلوس الداشة والطالعة' : 'Income & Expenses';
  String get debts => isArabic ? 'الديون' : 'Debts';
  String get debtCrusher => isArabic ? 'دعّاس الديون' : 'Debt Crusher';
  String get savings => isArabic ? 'التوفير' : 'Savings';
  String get wealthBuilder => isArabic ? 'تحت البلاطة' : 'Wealth Builder';
  String get empire => isArabic ? 'الإمبراطورية' : 'Empire';
  String get subscriptions => isArabic ? 'الاشتراكات' : 'Subscriptions';
  String get health => isArabic ? 'صحة الجيب' : 'Health';
  String get split => isArabic ? 'فالها علينا' : 'Split';
  String get settings => isArabic ? 'الإعدادات' : 'Settings';
  
  // Greetings (time-based)
  String get goodMorning => isArabic ? 'صباح الخير' : 'Good morning';
  String get goodAfternoon => isArabic ? 'مساء النور' : 'Good afternoon';
  String get goodEvening => isArabic ? 'مساء الخير' : 'Good evening';
  String get goodNight => isArabic ? 'تصبح على خير' : 'Good night';
  
  // Cash Flow Page
  String get balance => isArabic ? 'الرصيد' : 'Balance';
  String get income => isArabic ? 'الدخل' : 'Income';
  String get expenses => isArabic ? 'المصاريف' : 'Expenses';
  String get thisMonth => isArabic ? 'هالشهر' : 'This Month';
  String get today => isArabic ? 'اليوم' : 'Today';
  String get addIncome => isArabic ? 'دخل جديد 💰' : 'Add Income';
  String get addExpense => isArabic ? 'مصروف جديد 💸' : 'Add Expense';
  String get recentTransactions => isArabic ? 'آخر العمليات' : 'Recent Transactions';
  String get noTransactions => isArabic ? 'ما في شي بعد... 🤷' : 'Nothing here yet...';
  String get noTransactionsHint => isArabic ? 'ضيف أول عملية!' : 'Add your first transaction!';
  
  // Categories
  String get food => isArabic ? 'أكل' : 'Food';
  String get transport => isArabic ? 'مواصلات' : 'Transport';
  String get shopping => isArabic ? 'تسوق' : 'Shopping';
  String get entertainment => isArabic ? 'ترفيه' : 'Entertainment';
  String get bills => isArabic ? 'فواتير' : 'Bills';
  String get health2 => isArabic ? 'صحة' : 'Health';
  String get education => isArabic ? 'تعليم' : 'Education';
  String get salary => isArabic ? 'راتب' : 'Salary';
  String get freelance => isArabic ? 'عمل حر' : 'Freelance';
  String get gift => isArabic ? 'هدية' : 'Gift';
  String get investment => isArabic ? 'استثمار' : 'Investment';
  String get other => isArabic ? 'غيره' : 'Other';
  
  // Debts Page
  String get totalDebt => isArabic ? 'إجمالي الديون' : 'Total Debt';
  String get debtFree => isArabic ? 'خالي من الديون! 🎉' : 'Debt Free! 🎉';
  String get debtFreeDate => isArabic ? 'تاريخ التحرر' : 'Freedom Date';
  String get addDebt => isArabic ? 'دين جديد' : 'Add Debt';
  String get payDebt => isArabic ? 'سدد' : 'Pay';
  String get noDebts => isArabic ? 'ما عليك ديون! 🎊' : 'No debts! 🎊';
  String get noDebtsHint => isArabic ? 'استمر كذا!' : 'Keep it up!';
  String get avalanche => isArabic ? 'الانهيار 🏔️' : 'Avalanche';
  String get avalancheHint => isArabic ? 'فائدة عالية أول' : 'High interest first';
  String get snowball => isArabic ? 'كرة الثلج ⛄' : 'Snowball';
  String get snowballHint => isArabic ? 'رصيد قليل أول' : 'Lowest balance first';
  
  // Goals Page
  String get totalSaved => isArabic ? 'إجمالي التوفير' : 'Total Saved';
  String get goalTarget => isArabic ? 'الهدف' : 'Target';
  String get addGoal => isArabic ? 'هدف جديد' : 'Add Goal';
  String get deposit => isArabic ? 'إيداع' : 'Deposit';
  String get noGoals => isArabic ? 'ما في أهداف بعد 🎯' : 'No goals yet';
  String get noGoalsHint => isArabic ? 'حط لك هدف وابدأ الادخار!' : 'Set a goal and start saving!';
  String get goalReached => isArabic ? 'وصلت للهدف! 🎉' : 'Goal reached! 🎉';
  
  // Empire Page
  String get netWorth => isArabic ? 'صافي الثروة' : 'Net Worth';
  String get assets => isArabic ? 'الأصول' : 'Assets';
  String get liabilities => isArabic ? 'الالتزامات' : 'Liabilities';
  String get addAsset => isArabic ? 'أصل جديد' : 'Add Asset';
  String get addLiability => isArabic ? 'التزام جديد' : 'Add Liability';
  String get noAssets => isArabic ? 'ما في أصول' : 'No assets';
  String get noLiabilities => isArabic ? 'ما في التزامات' : 'No liabilities';
  
  // Subscriptions Page
  String get monthlyTotal => isArabic ? 'المجموع الشهري' : 'Monthly Total';
  String get yearlyTotal => isArabic ? 'المجموع السنوي' : 'Yearly Total';
  String get addSubscription => isArabic ? 'اشتراك جديد' : 'Add Subscription';
  String get noSubscriptions => isArabic ? 'ما في اشتراكات' : 'No subscriptions';
  String get active => isArabic ? 'فعّال' : 'Active';
  String get paused => isArabic ? 'موقف' : 'Paused';
  
  // Health Score Page
  String get financialHealth => isArabic ? 'صحتك المالية' : 'Financial Health';
  String get healthScore => isArabic ? 'درجة الصحة' : 'Health Score';
  String get excellent => isArabic ? 'ممتاز! 🌟' : 'Excellent!';
  String get good => isArabic ? 'حلو 👍' : 'Good';
  String get fair => isArabic ? 'معقول 🤔' : 'Fair';
  String get needsWork => isArabic ? 'يبي شغل 💪' : 'Needs Work';
  String get critical => isArabic ? 'حرج! ⚠️' : 'Critical!';
  
  // Split Page
  String get friends => isArabic ? 'الربع' : 'Friends';
  String get groups => isArabic ? 'المجموعات' : 'Groups';
  String get addFriend => isArabic ? 'صاحب جديد' : 'Add Friend';
  String get addGroup => isArabic ? 'قروب جديد' : 'Add Group';
  String get youOwe => isArabic ? 'عليك' : 'You Owe';
  String get owesYou => isArabic ? 'لك عنده' : 'Owes You';
  String get settleUp => isArabic ? 'سوّوا الحساب' : 'Settle Up';
  String get noFriends => isArabic ? 'ما ضفت ربع' : 'No friends added';
  
  // Settings Page
  String get profile => isArabic ? 'الملف الشخصي' : 'Profile';
  String get yourName => isArabic ? 'اسمك' : 'Your Name';
  String get appearance => isArabic ? 'المظهر' : 'Appearance';
  String get darkMode => isArabic ? 'الوضع الليلي' : 'Dark Mode';
  String get language => isArabic ? 'اللغة' : 'Language';
  String get currency => isArabic ? 'العملة' : 'Currency';
  String get notifications => isArabic ? 'الإشعارات' : 'Notifications';
  String get data => isArabic ? 'البيانات' : 'Data';
  String get exportData => isArabic ? 'تصدير البيانات' : 'Export Data';
  String get importData => isArabic ? 'استيراد البيانات' : 'Import Data';
  String get clearData => isArabic ? 'مسح البيانات' : 'Clear Data';
  String get about => isArabic ? 'عن التطبيق' : 'About';
  String get version => isArabic ? 'الإصدار' : 'Version';
  String get privacyPolicy => isArabic ? 'سياسة الخصوصية' : 'Privacy Policy';
  String get termsOfService => isArabic ? 'شروط الاستخدام' : 'Terms of Service';
  
  // Actions
  String get save => isArabic ? 'حفظ' : 'Save';
  String get cancel => isArabic ? 'إلغاء' : 'Cancel';
  String get delete => isArabic ? 'حذف' : 'Delete';
  String get edit => isArabic ? 'تعديل' : 'Edit';
  String get confirm => isArabic ? 'تأكيد' : 'Confirm';
  String get done => isArabic ? 'تم!' : 'Done!';
  String get add => isArabic ? 'إضافة' : 'Add';
  String get update => isArabic ? 'تحديث' : 'Update';
  
  // Toast Messages
  String get savedSuccess => isArabic ? 'تم الحفظ! ✅' : 'Saved! ✅';
  String get deletedSuccess => isArabic ? 'تم الحذف! 🗑️' : 'Deleted! 🗑️';
  String get error => isArabic ? 'صار خطأ! ❌' : 'Error! ❌';
  String get tryAgain => isArabic ? 'جرب مرة ثانية' : 'Try again';
  
  // 3D Carousel
  String get swipeToNavigate => isArabic ? 'اسحب للتنقل' : 'Swipe to navigate';
  String get tapToOpen => isArabic ? 'اضغط للفتح' : 'Tap to open';
  
  // Celebrations
  String get congratulations => isArabic ? 'مبروووك! 🎊' : 'Congratulations! 🎊';
  String get awesome => isArabic ? 'رهييييب! 🔥' : 'Awesome!';
  String get keepItUp => isArabic ? 'استمر! 💪' : 'Keep it up!';
  String get crushIt => isArabic ? 'دعّسها! 🎯' : 'Crush It!';
  
  // Empty States with humor
  String get emptyWallet => isArabic ? 'المحفظة فاضية... زي قلبي 💔' : 'Wallet\'s empty...';
  String get noMoney => isArabic ? 'وين الفلوس؟! 🤷‍♂️' : 'Where\'s the money?!';
  String get brokeAgain => isArabic ? 'مفلس مرة ثانية؟ 😅' : 'Broke again?';
  
  // Motivational
  String get youGotThis => isArabic ? 'تقدر عليها! 💪' : 'You got this!';
  String get almostThere => isArabic ? 'قربت توصل! 🏁' : 'Almost there!';
  String get greatProgress => isArabic ? 'تقدم رهيب! 📈' : 'Great progress!';
}

/// Singleton accessor
class L10n {
  static AppStrings of(bool isArabic) => AppStrings(isArabic: isArabic);
  
  static AppStrings get en => AppStrings(isArabic: false);
  static AppStrings get ar => AppStrings(isArabic: true);
}
