# 💰 CashFlow Pro - Premium Budget Tracker

> فلوسك تحت السيطرة - Your Money Under Control

A beautiful, modern Flutter budget tracking app with **3D carousel navigation**, **glassmorphism UI**, and full **Arabic (Gulf dialect)** support with funny translations!

## 🚀 Quick Start (VS Code + Xcode)

### Prerequisites
- Flutter SDK >= 3.0.0 ([Install Flutter](https://docs.flutter.dev/get-started/install))
- Xcode (for iOS) from Mac App Store
- VS Code with Flutter extension
- CocoaPods (`sudo gem install cocoapods`)

### Setup Instructions

```bash
# 1. Unzip and enter the project
unzip cashflow_pro_flutter.zip
cd cashflow_pro

# 2. Create the full Flutter project structure
flutter create . --project-name cashflow_pro --org com.example

# 3. Get dependencies
flutter pub get

# 4. For iOS, install pods
cd ios && pod install && cd ..

# 5. Run the app!
flutter run
```

### Running in VS Code
1. Open the `cashflow_pro` folder in VS Code
2. Press `F5` or click "Run and Debug"
3. Select iOS Simulator or Android Emulator

### Running on Physical iPhone
1. Open `ios/Runner.xcworkspace` in Xcode
2. Select your Team in Signing & Capabilities
3. Connect iPhone → Click Run

## ✨ Features

### 🎠 Premium 3D Carousel Navigation
- Stunning 3D card carousel for page navigation
- Smooth spring physics animations
- Swipe gestures with momentum
- Beautiful glassmorphism cards with depth effects

### 💬 Full Arabic Support
- Funny Gulf Arabic dialect translations
- RTL layout support
- Locale-aware formatting

### 📱 App Sections
1. **💰 Cash Flow** - Track income & expenses
2. **🎯 Debt Crusher** - Pay off debts strategically  
3. **🏦 Wealth Builder** - Save for your goals
4. **👑 Empire** - Track assets & net worth
5. **🔄 Subscriptions** - Manage recurring payments
6. **❤️ Financial Health** - Get your health score
7. **💸 Split Costs** - Split bills with friends
8. **⚙️ Settings** - Customize the app

### 🎨 Design Features
- Dark theme with glassmorphism
- Smooth animations using `flutter_animate`
- Beautiful gradients and shadows
- Premium card designs
- Haptic feedback

## 🚀 Getting Started

### Prerequisites
- Flutter SDK >= 3.0.0
- Dart >= 3.0.0

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/cashflow_pro.git

# Navigate to project
cd cashflow_pro

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Build for Production

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── core/
│   ├── theme/
│   │   └── app_theme.dart    # Premium theme & colors
│   └── constants/
│       └── app_strings.dart  # Translations (EN/AR)
├── shared/
│   ├── models/
│   │   └── models.dart       # Data models
│   ├── providers/
│   │   └── app_provider.dart # State management
│   └── widgets/
│       ├── glass_card.dart   # Glassmorphism widgets
│       └── carousel_3d.dart  # 3D carousel navigation
└── features/
    ├── onboarding/           # Welcome screens
    ├── home/                 # Main navigation
    ├── cashflow/             # Income/Expense tracking
    ├── debts/                # Debt management
    ├── goals/                # Savings goals
    ├── empire/               # Net worth tracking
    ├── subscriptions/        # Recurring payments
    ├── health/               # Financial health score
    ├── split/                # Bill splitting
    └── settings/             # App settings
```

## 🔧 Dependencies

```yaml
dependencies:
  provider: ^6.1.1           # State management
  shared_preferences: ^2.2.2 # Local storage
  flutter_animate: ^4.3.0    # Animations
  fl_chart: ^0.66.0          # Charts
  google_fonts: ^6.1.0       # Typography
  uuid: ^4.2.2               # Unique IDs
```

## 🌐 Supported Languages

| Language | Status | Dialect |
|----------|--------|---------|
| English  | ✅ | Standard |
| Arabic   | ✅ | Gulf/Khaleeji (Funny) |

### Arabic Translation Examples

| English | Arabic (Funny) |
|---------|----------------|
| Cash Flow | الفلوس الداشة والطالعة |
| Debt Crusher | دعّاس الديون |
| Wealth Builder | تحت البلاطة |
| Split Costs | فالها علينا |
| Financial Health | صحة الجيب |
| No transactions | ما في شي بعد... 🤷 |
| Debt Free! | خالي من الديون! 🎉 |

## 📱 Screenshots

*Coming soon...*

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Author

Built with ❤️ and Flutter

---

**Remember:** فلوسك تحت السيطرة! 💪
