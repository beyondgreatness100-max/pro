import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:equatable/equatable.dart';

const _uuid = Uuid();

/// Transaction Model
class Transaction extends Equatable {
  final String id;
  final String description;
  final double amount;
  final TransactionType type;
  final String categoryId;
  final String categoryIcon;
  final DateTime date;
  final bool isRecurring;
  final RecurringFrequency? recurringFrequency;
  final DateTime createdAt;

  Transaction({
    String? id,
    required this.description,
    required this.amount,
    required this.type,
    required this.categoryId,
    required this.categoryIcon,
    required this.date,
    this.isRecurring = false,
    this.recurringFrequency,
    DateTime? createdAt,
  })  : id = id ?? _uuid.v4(),
        createdAt = createdAt ?? DateTime.now();

  @override
  List<Object?> get props => [id, description, amount, type, categoryId, date];

  Map<String, dynamic> toJson() => {
        'id': id,
        'description': description,
        'amount': amount,
        'type': type.name,
        'categoryId': categoryId,
        'categoryIcon': categoryIcon,
        'date': date.toIso8601String(),
        'isRecurring': isRecurring,
        'recurringFrequency': recurringFrequency?.name,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
        id: json['id'],
        description: json['description'],
        amount: (json['amount'] as num).toDouble(),
        type: TransactionType.values.byName(json['type']),
        categoryId: json['categoryId'],
        categoryIcon: json['categoryIcon'],
        date: DateTime.parse(json['date']),
        isRecurring: json['isRecurring'] ?? false,
        recurringFrequency: json['recurringFrequency'] != null
            ? RecurringFrequency.values.byName(json['recurringFrequency'])
            : null,
        createdAt: DateTime.parse(json['createdAt']),
      );

  Transaction copyWith({
    String? description,
    double? amount,
    TransactionType? type,
    String? categoryId,
    String? categoryIcon,
    DateTime? date,
    bool? isRecurring,
    RecurringFrequency? recurringFrequency,
  }) =>
      Transaction(
        id: id,
        description: description ?? this.description,
        amount: amount ?? this.amount,
        type: type ?? this.type,
        categoryId: categoryId ?? this.categoryId,
        categoryIcon: categoryIcon ?? this.categoryIcon,
        date: date ?? this.date,
        isRecurring: isRecurring ?? this.isRecurring,
        recurringFrequency: recurringFrequency ?? this.recurringFrequency,
        createdAt: createdAt,
      );
}

enum TransactionType { income, expense }
enum RecurringFrequency { daily, weekly, biweekly, monthly, yearly }

/// Category Model
class Category extends Equatable {
  final String id;
  final String name;
  final String nameAr;
  final String icon;
  final Color color;
  final bool isIncome;
  final bool isCustom;

  const Category({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.icon,
    required this.color,
    this.isIncome = false,
    this.isCustom = false,
  });

  @override
  List<Object?> get props => [id, name, icon];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'nameAr': nameAr,
        'icon': icon,
        'color': color.value,
        'isIncome': isIncome,
        'isCustom': isCustom,
      };

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json['id'],
        name: json['name'],
        nameAr: json['nameAr'] ?? json['name'],
        icon: json['icon'],
        color: Color(json['color']),
        isIncome: json['isIncome'] ?? false,
        isCustom: json['isCustom'] ?? false,
      );
}

/// Debt Model
class Debt extends Equatable {
  final String id;
  final String name;
  final String icon;
  final DebtType type;
  final double originalAmount;
  final double balance;
  final double interestRate;
  final double minimumPayment;
  final DateTime? dueDate;
  final bool autoPayEnabled;
  final RecurringFrequency? autoPayFrequency;
  final double? autoPayAmount;
  final DateTime createdAt;

  Debt({
    String? id,
    required this.name,
    required this.icon,
    required this.type,
    required this.originalAmount,
    required this.balance,
    this.interestRate = 0,
    this.minimumPayment = 0,
    this.dueDate,
    this.autoPayEnabled = false,
    this.autoPayFrequency,
    this.autoPayAmount,
    DateTime? createdAt,
  })  : id = id ?? _uuid.v4(),
        createdAt = createdAt ?? DateTime.now();

  @override
  List<Object?> get props => [id, name, balance];

  double get progress => originalAmount > 0 
      ? ((originalAmount - balance) / originalAmount * 100).clamp(0, 100) 
      : 0;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'icon': icon,
        'type': type.name,
        'originalAmount': originalAmount,
        'balance': balance,
        'interestRate': interestRate,
        'minimumPayment': minimumPayment,
        'dueDate': dueDate?.toIso8601String(),
        'autoPayEnabled': autoPayEnabled,
        'autoPayFrequency': autoPayFrequency?.name,
        'autoPayAmount': autoPayAmount,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Debt.fromJson(Map<String, dynamic> json) => Debt(
        id: json['id'],
        name: json['name'],
        icon: json['icon'],
        type: DebtType.values.byName(json['type']),
        originalAmount: (json['originalAmount'] as num).toDouble(),
        balance: (json['balance'] as num).toDouble(),
        interestRate: (json['interestRate'] as num?)?.toDouble() ?? 0,
        minimumPayment: (json['minimumPayment'] as num?)?.toDouble() ?? 0,
        dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
        autoPayEnabled: json['autoPayEnabled'] ?? false,
        autoPayFrequency: json['autoPayFrequency'] != null
            ? RecurringFrequency.values.byName(json['autoPayFrequency'])
            : null,
        autoPayAmount: (json['autoPayAmount'] as num?)?.toDouble(),
        createdAt: DateTime.parse(json['createdAt']),
      );

  Debt copyWith({
    String? name,
    String? icon,
    DebtType? type,
    double? originalAmount,
    double? balance,
    double? interestRate,
    double? minimumPayment,
    DateTime? dueDate,
    bool? autoPayEnabled,
    RecurringFrequency? autoPayFrequency,
    double? autoPayAmount,
  }) =>
      Debt(
        id: id,
        name: name ?? this.name,
        icon: icon ?? this.icon,
        type: type ?? this.type,
        originalAmount: originalAmount ?? this.originalAmount,
        balance: balance ?? this.balance,
        interestRate: interestRate ?? this.interestRate,
        minimumPayment: minimumPayment ?? this.minimumPayment,
        dueDate: dueDate ?? this.dueDate,
        autoPayEnabled: autoPayEnabled ?? this.autoPayEnabled,
        autoPayFrequency: autoPayFrequency ?? this.autoPayFrequency,
        autoPayAmount: autoPayAmount ?? this.autoPayAmount,
        createdAt: createdAt,
      );
}

enum DebtType { creditCard, loan, mortgage, personal, student, car, medical, other }

/// Goal Model
class Goal extends Equatable {
  final String id;
  final String name;
  final String icon;
  final GoalType type;
  final double target;
  final double saved;
  final DateTime? deadline;
  final bool autoSaveEnabled;
  final RecurringFrequency? autoSaveFrequency;
  final double? autoSaveAmount;
  final DateTime createdAt;

  Goal({
    String? id,
    required this.name,
    required this.icon,
    required this.type,
    required this.target,
    this.saved = 0,
    this.deadline,
    this.autoSaveEnabled = false,
    this.autoSaveFrequency,
    this.autoSaveAmount,
    DateTime? createdAt,
  })  : id = id ?? _uuid.v4(),
        createdAt = createdAt ?? DateTime.now();

  @override
  List<Object?> get props => [id, name, target, saved];

  double get progress => target > 0 ? (saved / target * 100).clamp(0, 100) : 0;
  double get remaining => (target - saved).clamp(0, double.infinity);
  bool get isCompleted => saved >= target;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'icon': icon,
        'type': type.name,
        'target': target,
        'saved': saved,
        'deadline': deadline?.toIso8601String(),
        'autoSaveEnabled': autoSaveEnabled,
        'autoSaveFrequency': autoSaveFrequency?.name,
        'autoSaveAmount': autoSaveAmount,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Goal.fromJson(Map<String, dynamic> json) => Goal(
        id: json['id'],
        name: json['name'],
        icon: json['icon'],
        type: GoalType.values.byName(json['type']),
        target: (json['target'] as num).toDouble(),
        saved: (json['saved'] as num?)?.toDouble() ?? 0,
        deadline: json['deadline'] != null ? DateTime.parse(json['deadline']) : null,
        autoSaveEnabled: json['autoSaveEnabled'] ?? false,
        autoSaveFrequency: json['autoSaveFrequency'] != null
            ? RecurringFrequency.values.byName(json['autoSaveFrequency'])
            : null,
        autoSaveAmount: (json['autoSaveAmount'] as num?)?.toDouble(),
        createdAt: DateTime.parse(json['createdAt']),
      );

  Goal copyWith({
    String? name,
    String? icon,
    GoalType? type,
    double? target,
    double? saved,
    DateTime? deadline,
    bool? autoSaveEnabled,
    RecurringFrequency? autoSaveFrequency,
    double? autoSaveAmount,
  }) =>
      Goal(
        id: id,
        name: name ?? this.name,
        icon: icon ?? this.icon,
        type: type ?? this.type,
        target: target ?? this.target,
        saved: saved ?? this.saved,
        deadline: deadline ?? this.deadline,
        autoSaveEnabled: autoSaveEnabled ?? this.autoSaveEnabled,
        autoSaveFrequency: autoSaveFrequency ?? this.autoSaveFrequency,
        autoSaveAmount: autoSaveAmount ?? this.autoSaveAmount,
        createdAt: createdAt,
      );
}

enum GoalType { emergency, vacation, car, house, education, wedding, retirement, gadget, other }

/// Subscription Model
class Subscription extends Equatable {
  final String id;
  final String name;
  final String icon;
  final SubscriptionType type;
  final double amount;
  final RecurringFrequency frequency;
  final DateTime nextBillingDate;
  final bool isActive;
  final DateTime createdAt;

  Subscription({
    String? id,
    required this.name,
    required this.icon,
    required this.type,
    required this.amount,
    required this.frequency,
    required this.nextBillingDate,
    this.isActive = true,
    DateTime? createdAt,
  })  : id = id ?? _uuid.v4(),
        createdAt = createdAt ?? DateTime.now();

  @override
  List<Object?> get props => [id, name, amount];

  double get monthlyAmount {
    switch (frequency) {
      case RecurringFrequency.daily:
        return amount * 30;
      case RecurringFrequency.weekly:
        return amount * 4;
      case RecurringFrequency.biweekly:
        return amount * 2;
      case RecurringFrequency.monthly:
        return amount;
      case RecurringFrequency.yearly:
        return amount / 12;
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'icon': icon,
        'type': type.name,
        'amount': amount,
        'frequency': frequency.name,
        'nextBillingDate': nextBillingDate.toIso8601String(),
        'isActive': isActive,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Subscription.fromJson(Map<String, dynamic> json) => Subscription(
        id: json['id'],
        name: json['name'],
        icon: json['icon'],
        type: SubscriptionType.values.byName(json['type']),
        amount: (json['amount'] as num).toDouble(),
        frequency: RecurringFrequency.values.byName(json['frequency']),
        nextBillingDate: DateTime.parse(json['nextBillingDate']),
        isActive: json['isActive'] ?? true,
        createdAt: DateTime.parse(json['createdAt']),
      );

  Subscription copyWith({
    String? name,
    String? icon,
    SubscriptionType? type,
    double? amount,
    RecurringFrequency? frequency,
    DateTime? nextBillingDate,
    bool? isActive,
  }) =>
      Subscription(
        id: id,
        name: name ?? this.name,
        icon: icon ?? this.icon,
        type: type ?? this.type,
        amount: amount ?? this.amount,
        frequency: frequency ?? this.frequency,
        nextBillingDate: nextBillingDate ?? this.nextBillingDate,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt,
      );
}

enum SubscriptionType { streaming, music, gaming, software, fitness, news, cloud, food, other }

/// Asset Model
class Asset extends Equatable {
  final String id;
  final String name;
  final String icon;
  final AssetType type;
  final double value;
  final DateTime createdAt;

  Asset({
    String? id,
    required this.name,
    required this.icon,
    required this.type,
    required this.value,
    DateTime? createdAt,
  })  : id = id ?? _uuid.v4(),
        createdAt = createdAt ?? DateTime.now();

  @override
  List<Object?> get props => [id, name, value];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'icon': icon,
        'type': type.name,
        'value': value,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Asset.fromJson(Map<String, dynamic> json) => Asset(
        id: json['id'],
        name: json['name'],
        icon: json['icon'],
        type: AssetType.values.byName(json['type']),
        value: (json['value'] as num).toDouble(),
        createdAt: DateTime.parse(json['createdAt']),
      );

  Asset copyWith({String? name, String? icon, AssetType? type, double? value}) =>
      Asset(
        id: id,
        name: name ?? this.name,
        icon: icon ?? this.icon,
        type: type ?? this.type,
        value: value ?? this.value,
        createdAt: createdAt,
      );
}

enum AssetType { cash, stocks, crypto, realEstate, vehicle, jewelry, business, other }

/// Liability Model
class Liability extends Equatable {
  final String id;
  final String name;
  final String icon;
  final LiabilityType type;
  final double value;
  final DateTime createdAt;

  Liability({
    String? id,
    required this.name,
    required this.icon,
    required this.type,
    required this.value,
    DateTime? createdAt,
  })  : id = id ?? _uuid.v4(),
        createdAt = createdAt ?? DateTime.now();

  @override
  List<Object?> get props => [id, name, value];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'icon': icon,
        'type': type.name,
        'value': value,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Liability.fromJson(Map<String, dynamic> json) => Liability(
        id: json['id'],
        name: json['name'],
        icon: json['icon'],
        type: LiabilityType.values.byName(json['type']),
        value: (json['value'] as num).toDouble(),
        createdAt: DateTime.parse(json['createdAt']),
      );

  Liability copyWith({String? name, String? icon, LiabilityType? type, double? value}) =>
      Liability(
        id: id,
        name: name ?? this.name,
        icon: icon ?? this.icon,
        type: type ?? this.type,
        value: value ?? this.value,
        createdAt: createdAt,
      );
}

enum LiabilityType { mortgage, carLoan, studentLoan, personalLoan, creditCard, other }

/// Friend Model for Split
class Friend extends Equatable {
  final String id;
  final String name;
  final String? avatar;
  final double balance; // Positive = they owe you, Negative = you owe them
  final DateTime createdAt;

  Friend({
    String? id,
    required this.name,
    this.avatar,
    this.balance = 0,
    DateTime? createdAt,
  })  : id = id ?? _uuid.v4(),
        createdAt = createdAt ?? DateTime.now();

  @override
  List<Object?> get props => [id, name];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'avatar': avatar,
        'balance': balance,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Friend.fromJson(Map<String, dynamic> json) => Friend(
        id: json['id'],
        name: json['name'],
        avatar: json['avatar'],
        balance: (json['balance'] as num?)?.toDouble() ?? 0,
        createdAt: DateTime.parse(json['createdAt']),
      );

  Friend copyWith({String? name, String? avatar, double? balance}) =>
      Friend(
        id: id,
        name: name ?? this.name,
        avatar: avatar ?? this.avatar,
        balance: balance ?? this.balance,
        createdAt: createdAt,
      );
}

/// Split Group Model
class SplitGroup extends Equatable {
  final String id;
  final String name;
  final String icon;
  final List<String> memberIds;
  final DateTime createdAt;

  SplitGroup({
    String? id,
    required this.name,
    required this.icon,
    required this.memberIds,
    DateTime? createdAt,
  })  : id = id ?? _uuid.v4(),
        createdAt = createdAt ?? DateTime.now();

  @override
  List<Object?> get props => [id, name];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'icon': icon,
        'memberIds': memberIds,
        'createdAt': createdAt.toIso8601String(),
      };

  factory SplitGroup.fromJson(Map<String, dynamic> json) => SplitGroup(
        id: json['id'],
        name: json['name'],
        icon: json['icon'],
        memberIds: List<String>.from(json['memberIds']),
        createdAt: DateTime.parse(json['createdAt']),
      );
}

/// Currency Model
class CurrencyModel {
  final String code;
  final String symbol;
  final String name;
  final String nameAr;
  final String flag;

  const CurrencyModel({
    required this.code,
    required this.symbol,
    required this.name,
    required this.nameAr,
    required this.flag,
  });
}

/// Default Categories
class DefaultCategories {
  static const List<Category> expense = [
    Category(id: 'food', name: 'Food', nameAr: 'أكل', icon: '🍔', color: Color(0xFFf97316)),
    Category(id: 'transport', name: 'Transport', nameAr: 'مواصلات', icon: '🚗', color: Color(0xFF3b82f6)),
    Category(id: 'shopping', name: 'Shopping', nameAr: 'تسوق', icon: '🛍️', color: Color(0xFFec4899)),
    Category(id: 'entertainment', name: 'Entertainment', nameAr: 'ترفيه', icon: '🎮', color: Color(0xFF8b5cf6)),
    Category(id: 'bills', name: 'Bills', nameAr: 'فواتير', icon: '📱', color: Color(0xFFef4444)),
    Category(id: 'health', name: 'Health', nameAr: 'صحة', icon: '💊', color: Color(0xFF22c55e)),
    Category(id: 'education', name: 'Education', nameAr: 'تعليم', icon: '📚', color: Color(0xFF06b6d4)),
    Category(id: 'other', name: 'Other', nameAr: 'غيره', icon: '📦', color: Color(0xFF64748b)),
  ];

  static const List<Category> income = [
    Category(id: 'salary', name: 'Salary', nameAr: 'راتب', icon: '💰', color: Color(0xFF22c55e), isIncome: true),
    Category(id: 'freelance', name: 'Freelance', nameAr: 'عمل حر', icon: '💻', color: Color(0xFF3b82f6), isIncome: true),
    Category(id: 'investment', name: 'Investment', nameAr: 'استثمار', icon: '📈', color: Color(0xFF8b5cf6), isIncome: true),
    Category(id: 'gift', name: 'Gift', nameAr: 'هدية', icon: '🎁', color: Color(0xFFec4899), isIncome: true),
    Category(id: 'other_income', name: 'Other', nameAr: 'غيره', icon: '💵', color: Color(0xFF64748b), isIncome: true),
  ];
}

/// Default Currencies
class DefaultCurrencies {
  static const List<CurrencyModel> all = [
    // Gulf
    CurrencyModel(code: 'AED', symbol: 'د.إ', name: 'UAE Dirham', nameAr: 'درهم إماراتي', flag: '🇦🇪'),
    CurrencyModel(code: 'SAR', symbol: 'ر.س', name: 'Saudi Riyal', nameAr: 'ريال سعودي', flag: '🇸🇦'),
    CurrencyModel(code: 'KWD', symbol: 'د.ك', name: 'Kuwaiti Dinar', nameAr: 'دينار كويتي', flag: '🇰🇼'),
    CurrencyModel(code: 'BHD', symbol: 'د.ب', name: 'Bahraini Dinar', nameAr: 'دينار بحريني', flag: '🇧🇭'),
    CurrencyModel(code: 'OMR', symbol: 'ر.ع', name: 'Omani Rial', nameAr: 'ريال عماني', flag: '🇴🇲'),
    CurrencyModel(code: 'QAR', symbol: 'ر.ق', name: 'Qatari Riyal', nameAr: 'ريال قطري', flag: '🇶🇦'),
    // Middle East
    CurrencyModel(code: 'EGP', symbol: 'ج.م', name: 'Egyptian Pound', nameAr: 'جنيه مصري', flag: '🇪🇬'),
    CurrencyModel(code: 'JOD', symbol: 'د.أ', name: 'Jordanian Dinar', nameAr: 'دينار أردني', flag: '🇯🇴'),
    CurrencyModel(code: 'LBP', symbol: 'ل.ل', name: 'Lebanese Pound', nameAr: 'ليرة لبنانية', flag: '🇱🇧'),
    CurrencyModel(code: 'IQD', symbol: 'د.ع', name: 'Iraqi Dinar', nameAr: 'دينار عراقي', flag: '🇮🇶'),
    // International
    CurrencyModel(code: 'USD', symbol: '\$', name: 'US Dollar', nameAr: 'دولار أمريكي', flag: '🇺🇸'),
    CurrencyModel(code: 'EUR', symbol: '€', name: 'Euro', nameAr: 'يورو', flag: '🇪🇺'),
    CurrencyModel(code: 'GBP', symbol: '£', name: 'British Pound', nameAr: 'جنيه إسترليني', flag: '🇬🇧'),
    CurrencyModel(code: 'INR', symbol: '₹', name: 'Indian Rupee', nameAr: 'روبية هندية', flag: '🇮🇳'),
    CurrencyModel(code: 'PKR', symbol: 'Rs', name: 'Pakistani Rupee', nameAr: 'روبية باكستانية', flag: '🇵🇰'),
  ];
}
