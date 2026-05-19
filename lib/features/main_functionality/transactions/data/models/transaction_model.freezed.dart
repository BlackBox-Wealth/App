// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TransactionModel {
  String get id;
  String get accountId;
  String get userId;
  double get amount;
  String get transactionType;
  String get category;
  String get description;
  String get status;
  double get riskScore;
  String? get budgetAlert;
  DateTime get createdAt;
  String? get toAccountId;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransactionModelCopyWith<TransactionModel> get copyWith =>
      _$TransactionModelCopyWithImpl<TransactionModel>(
          this as TransactionModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransactionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.riskScore, riskScore) ||
                other.riskScore == riskScore) &&
            (identical(other.budgetAlert, budgetAlert) ||
                other.budgetAlert == budgetAlert) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.toAccountId, toAccountId) ||
                other.toAccountId == toAccountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, accountId, userId, amount,
      transactionType, category, description, status, riskScore, budgetAlert, createdAt, toAccountId);

  @override
  String toString() {
    return 'TransactionModel(id: $id, accountId: $accountId, userId: $userId, amount: $amount, transactionType: $transactionType, category: $category, description: $description, status: $status, riskScore: $riskScore, budgetAlert: $budgetAlert, createdAt: $createdAt, toAccountId: $toAccountId)';
  }
}

/// @nodoc
abstract mixin class $TransactionModelCopyWith<$Res> {
  factory $TransactionModelCopyWith(
          TransactionModel value, $Res Function(TransactionModel) _then) =
      _$TransactionModelCopyWithImpl;

  @useResult
  $Res call({
    String id,
    String accountId,
    String userId,
    double amount,
    String transactionType,
    String category,
    String description,
    String status,
    double riskScore,
    String? budgetAlert,
    DateTime createdAt,
    String? toAccountId,
  });
}

/// @nodoc
class _$TransactionModelCopyWithImpl<$Res>
    implements $TransactionModelCopyWith<$Res> {
  _$TransactionModelCopyWithImpl(this._self, this._then);

  final TransactionModel _self;
  final $Res Function(TransactionModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? accountId = null,
    Object? userId = null,
    Object? amount = null,
    Object? transactionType = null,
    Object? category = null,
    Object? description = null,
    Object? status = null,
    Object? riskScore = null,
    Object? budgetAlert = freezed,
    Object? createdAt = null,
    Object? toAccountId = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id ? _self.id : id as String,
      accountId: null == accountId ? _self.accountId : accountId as String,
      userId: null == userId ? _self.userId : userId as String,
      amount: null == amount ? _self.amount : amount as double,
      transactionType: null == transactionType
          ? _self.transactionType
          : transactionType as String,
      category: null == category ? _self.category : category as String,
      description:
          null == description ? _self.description : description as String,
      status: null == status ? _self.status : status as String,
      riskScore: null == riskScore ? _self.riskScore : riskScore as double,
      budgetAlert:
          freezed == budgetAlert ? _self.budgetAlert : budgetAlert as String?,
      createdAt: null == createdAt ? _self.createdAt : createdAt as DateTime,
      toAccountId:
          freezed == toAccountId ? _self.toAccountId : toAccountId as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _TransactionModel extends TransactionModel {
  const _TransactionModel({
    required this.id,
    required this.accountId,
    required this.userId,
    required this.amount,
    required this.transactionType,
    required this.category,
    required this.description,
    required this.status,
    required this.riskScore,
    this.budgetAlert,
    required this.createdAt,
    this.toAccountId,
  }) : super._();

  factory _TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);

  @override
  final String id;
  @JsonKey(name: 'account_id')
  @override
  final String accountId;
  @JsonKey(name: 'user_id')
  @override
  final String userId;
  @override
  final double amount;
  @JsonKey(name: 'transaction_type')
  @override
  final String transactionType;
  @override
  final String category;
  @override
  final String description;
  @override
  final String status;
  @JsonKey(name: 'risk_score')
  @override
  final double riskScore;
  @JsonKey(name: 'budget_alert')
  @override
  final String? budgetAlert;
  @JsonKey(name: 'created_at')
  @override
  final DateTime createdAt;
  @JsonKey(name: 'to_account_id')
  @override
  final String? toAccountId;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TransactionModelCopyWith<_TransactionModel> get copyWith =>
      __$TransactionModelCopyWithImpl<_TransactionModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$TransactionModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TransactionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.riskScore, riskScore) ||
                other.riskScore == riskScore) &&
            (identical(other.budgetAlert, budgetAlert) ||
                other.budgetAlert == budgetAlert) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.toAccountId, toAccountId) ||
                other.toAccountId == toAccountId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, accountId, userId, amount,
      transactionType, category, description, status, riskScore, budgetAlert, createdAt, toAccountId);

  @override
  String toString() {
    return 'TransactionModel(id: $id, accountId: $accountId, userId: $userId, amount: $amount, transactionType: $transactionType, category: $category, description: $description, status: $status, riskScore: $riskScore, budgetAlert: $budgetAlert, createdAt: $createdAt, toAccountId: $toAccountId)';
  }
}

/// @nodoc
abstract mixin class _$TransactionModelCopyWith<$Res>
    implements $TransactionModelCopyWith<$Res> {
  factory _$TransactionModelCopyWith(
          _TransactionModel value, $Res Function(_TransactionModel) _then) =
      __$TransactionModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    String id,
    String accountId,
    String userId,
    double amount,
    String transactionType,
    String category,
    String description,
    String status,
    double riskScore,
    String? budgetAlert,
    DateTime createdAt,
    String? toAccountId,
  });
}

/// @nodoc
class __$TransactionModelCopyWithImpl<$Res>
    implements _$TransactionModelCopyWith<$Res> {
  __$TransactionModelCopyWithImpl(this._self, this._then);

  final _TransactionModel _self;
  final $Res Function(_TransactionModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? accountId = null,
    Object? userId = null,
    Object? amount = null,
    Object? transactionType = null,
    Object? category = null,
    Object? description = null,
    Object? status = null,
    Object? riskScore = null,
    Object? budgetAlert = freezed,
    Object? createdAt = null,
    Object? toAccountId = freezed,
  }) {
    return _then(_TransactionModel(
      id: null == id ? _self.id : id as String,
      accountId: null == accountId ? _self.accountId : accountId as String,
      userId: null == userId ? _self.userId : userId as String,
      amount: null == amount ? _self.amount : amount as double,
      transactionType: null == transactionType
          ? _self.transactionType
          : transactionType as String,
      category: null == category ? _self.category : category as String,
      description:
          null == description ? _self.description : description as String,
      status: null == status ? _self.status : status as String,
      riskScore: null == riskScore ? _self.riskScore : riskScore as double,
      budgetAlert:
          freezed == budgetAlert ? _self.budgetAlert : budgetAlert as String?,
      createdAt: null == createdAt ? _self.createdAt : createdAt as DateTime,
      toAccountId:
          freezed == toAccountId ? _self.toAccountId : toAccountId as String?,
    ));
  }
}

// ─── SpendingAnalysisModel ────────────────────────────────────────────────────

/// @nodoc
mixin _$SpendingAnalysisModel {
  int get periodMonths;
  double get totalSpent;
  List<CategorySpendingModel> get categories;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SpendingAnalysisModelCopyWith<SpendingAnalysisModel> get copyWith =>
      _$SpendingAnalysisModelCopyWithImpl<SpendingAnalysisModel>(
          this as SpendingAnalysisModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SpendingAnalysisModel &&
            (identical(other.periodMonths, periodMonths) ||
                other.periodMonths == periodMonths) &&
            (identical(other.totalSpent, totalSpent) ||
                other.totalSpent == totalSpent) &&
            const DeepCollectionEquality()
                .equals(other.categories, categories));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, periodMonths, totalSpent,
      const DeepCollectionEquality().hash(categories));

  @override
  String toString() {
    return 'SpendingAnalysisModel(periodMonths: $periodMonths, totalSpent: $totalSpent, categories: $categories)';
  }
}

/// @nodoc
abstract mixin class $SpendingAnalysisModelCopyWith<$Res> {
  factory $SpendingAnalysisModelCopyWith(SpendingAnalysisModel value,
          $Res Function(SpendingAnalysisModel) _then) =
      _$SpendingAnalysisModelCopyWithImpl;

  @useResult
  $Res call({int periodMonths, double totalSpent, List<CategorySpendingModel> categories});
}

/// @nodoc
class _$SpendingAnalysisModelCopyWithImpl<$Res>
    implements $SpendingAnalysisModelCopyWith<$Res> {
  _$SpendingAnalysisModelCopyWithImpl(this._self, this._then);

  final SpendingAnalysisModel _self;
  final $Res Function(SpendingAnalysisModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? periodMonths = null,
    Object? totalSpent = null,
    Object? categories = null,
  }) {
    return _then(_self.copyWith(
      periodMonths:
          null == periodMonths ? _self.periodMonths : periodMonths as int,
      totalSpent: null == totalSpent ? _self.totalSpent : totalSpent as double,
      categories: null == categories
          ? _self.categories
          : categories as List<CategorySpendingModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _SpendingAnalysisModel extends SpendingAnalysisModel {
  const _SpendingAnalysisModel({
    required this.periodMonths,
    required this.totalSpent,
    required final List<CategorySpendingModel> categories,
  })  : _categories = categories,
        super._();

  factory _SpendingAnalysisModel.fromJson(Map<String, dynamic> json) =>
      _$SpendingAnalysisModelFromJson(json);

  @JsonKey(name: 'period_months')
  @override
  final int periodMonths;
  @JsonKey(name: 'total_spent')
  @override
  final double totalSpent;
  final List<CategorySpendingModel> _categories;
  @override
  List<CategorySpendingModel> get categories {
    if (_categories is EqualUnmodifiableListView) return _categories;
    return EqualUnmodifiableListView(_categories);
  }

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SpendingAnalysisModelCopyWith<_SpendingAnalysisModel> get copyWith =>
      __$SpendingAnalysisModelCopyWithImpl<_SpendingAnalysisModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$SpendingAnalysisModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SpendingAnalysisModel &&
            (identical(other.periodMonths, periodMonths) ||
                other.periodMonths == periodMonths) &&
            (identical(other.totalSpent, totalSpent) ||
                other.totalSpent == totalSpent) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, periodMonths, totalSpent,
      const DeepCollectionEquality().hash(_categories));

  @override
  String toString() {
    return 'SpendingAnalysisModel(periodMonths: $periodMonths, totalSpent: $totalSpent, categories: $categories)';
  }
}

/// @nodoc
abstract mixin class _$SpendingAnalysisModelCopyWith<$Res>
    implements $SpendingAnalysisModelCopyWith<$Res> {
  factory _$SpendingAnalysisModelCopyWith(_SpendingAnalysisModel value,
          $Res Function(_SpendingAnalysisModel) _then) =
      __$SpendingAnalysisModelCopyWithImpl;

  @override
  @useResult
  $Res call({int periodMonths, double totalSpent, List<CategorySpendingModel> categories});
}

/// @nodoc
class __$SpendingAnalysisModelCopyWithImpl<$Res>
    implements _$SpendingAnalysisModelCopyWith<$Res> {
  __$SpendingAnalysisModelCopyWithImpl(this._self, this._then);

  final _SpendingAnalysisModel _self;
  final $Res Function(_SpendingAnalysisModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? periodMonths = null,
    Object? totalSpent = null,
    Object? categories = null,
  }) {
    return _then(_SpendingAnalysisModel(
      periodMonths:
          null == periodMonths ? _self.periodMonths : periodMonths as int,
      totalSpent: null == totalSpent ? _self.totalSpent : totalSpent as double,
      categories: null == categories
          ? _self._categories
          : categories as List<CategorySpendingModel>,
    ));
  }
}

// ─── CategorySpendingModel ────────────────────────────────────────────────────

/// @nodoc
mixin _$CategorySpendingModel {
  String get category;
  double get total;
  int get count;
  double get average;
  double get percentage;

  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CategorySpendingModelCopyWith<CategorySpendingModel> get copyWith =>
      _$CategorySpendingModelCopyWithImpl<CategorySpendingModel>(
          this as CategorySpendingModel, _$identity);

  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CategorySpendingModel &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.average, average) || other.average == average) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, category, total, count, average, percentage);

  @override
  String toString() {
    return 'CategorySpendingModel(category: $category, total: $total, count: $count, average: $average, percentage: $percentage)';
  }
}

/// @nodoc
abstract mixin class $CategorySpendingModelCopyWith<$Res> {
  factory $CategorySpendingModelCopyWith(CategorySpendingModel value,
          $Res Function(CategorySpendingModel) _then) =
      _$CategorySpendingModelCopyWithImpl;

  @useResult
  $Res call({
    String category,
    double total,
    int count,
    double average,
    double percentage,
  });
}

/// @nodoc
class _$CategorySpendingModelCopyWithImpl<$Res>
    implements $CategorySpendingModelCopyWith<$Res> {
  _$CategorySpendingModelCopyWithImpl(this._self, this._then);

  final CategorySpendingModel _self;
  final $Res Function(CategorySpendingModel) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? total = null,
    Object? count = null,
    Object? average = null,
    Object? percentage = null,
  }) {
    return _then(_self.copyWith(
      category: null == category ? _self.category : category as String,
      total: null == total ? _self.total : total as double,
      count: null == count ? _self.count : count as int,
      average: null == average ? _self.average : average as double,
      percentage: null == percentage ? _self.percentage : percentage as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _CategorySpendingModel extends CategorySpendingModel {
  const _CategorySpendingModel({
    required this.category,
    required this.total,
    required this.count,
    required this.average,
    required this.percentage,
  }) : super._();

  factory _CategorySpendingModel.fromJson(Map<String, dynamic> json) =>
      _$CategorySpendingModelFromJson(json);

  @override
  final String category;
  @override
  final double total;
  @override
  final int count;
  @override
  final double average;
  @override
  final double percentage;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CategorySpendingModelCopyWith<_CategorySpendingModel> get copyWith =>
      __$CategorySpendingModelCopyWithImpl<_CategorySpendingModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() => _$CategorySpendingModelToJson(this);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CategorySpendingModel &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.average, average) || other.average == average) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, category, total, count, average, percentage);

  @override
  String toString() {
    return 'CategorySpendingModel(category: $category, total: $total, count: $count, average: $average, percentage: $percentage)';
  }
}

/// @nodoc
abstract mixin class _$CategorySpendingModelCopyWith<$Res>
    implements $CategorySpendingModelCopyWith<$Res> {
  factory _$CategorySpendingModelCopyWith(_CategorySpendingModel value,
          $Res Function(_CategorySpendingModel) _then) =
      __$CategorySpendingModelCopyWithImpl;

  @override
  @useResult
  $Res call({
    String category,
    double total,
    int count,
    double average,
    double percentage,
  });
}

/// @nodoc
class __$CategorySpendingModelCopyWithImpl<$Res>
    implements _$CategorySpendingModelCopyWith<$Res> {
  __$CategorySpendingModelCopyWithImpl(this._self, this._then);

  final _CategorySpendingModel _self;
  final $Res Function(_CategorySpendingModel) _then;

  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? category = null,
    Object? total = null,
    Object? count = null,
    Object? average = null,
    Object? percentage = null,
  }) {
    return _then(_CategorySpendingModel(
      category: null == category ? _self.category : category as String,
      total: null == total ? _self.total : total as double,
      count: null == count ? _self.count : count as int,
      average: null == average ? _self.average : average as double,
      percentage: null == percentage ? _self.percentage : percentage as double,
    ));
  }
}

// dart format on
