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

 String get id; String get account_id; String get user_id; double get amount; String get transaction_type; String get category; String get description; String get status; double get risk_score; DateTime get created_at; String? get to_account_id;
/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionModelCopyWith<TransactionModel> get copyWith => _$TransactionModelCopyWithImpl<TransactionModel>(this as TransactionModel, _$identity);

  /// Serializes this TransactionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.account_id, account_id) || other.account_id == account_id)&&(identical(other.user_id, user_id) || other.user_id == user_id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.transaction_type, transaction_type) || other.transaction_type == transaction_type)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.risk_score, risk_score) || other.risk_score == risk_score)&&(identical(other.created_at, created_at) || other.created_at == created_at)&&(identical(other.to_account_id, to_account_id) || other.to_account_id == to_account_id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,account_id,user_id,amount,transaction_type,category,description,status,risk_score,created_at,to_account_id);

@override
String toString() {
  return 'TransactionModel(id: $id, account_id: $account_id, user_id: $user_id, amount: $amount, transaction_type: $transaction_type, category: $category, description: $description, status: $status, risk_score: $risk_score, created_at: $created_at, to_account_id: $to_account_id)';
}


}

/// @nodoc
abstract mixin class $TransactionModelCopyWith<$Res>  {
  factory $TransactionModelCopyWith(TransactionModel value, $Res Function(TransactionModel) _then) = _$TransactionModelCopyWithImpl;
@useResult
$Res call({
 String id, String account_id, String user_id, double amount, String transaction_type, String category, String description, String status, double risk_score, DateTime created_at, String? to_account_id
});




}
/// @nodoc
class _$TransactionModelCopyWithImpl<$Res>
    implements $TransactionModelCopyWith<$Res> {
  _$TransactionModelCopyWithImpl(this._self, this._then);

  final TransactionModel _self;
  final $Res Function(TransactionModel) _then;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? account_id = null,Object? user_id = null,Object? amount = null,Object? transaction_type = null,Object? category = null,Object? description = null,Object? status = null,Object? risk_score = null,Object? created_at = null,Object? to_account_id = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,account_id: null == account_id ? _self.account_id : account_id // ignore: cast_nullable_to_non_nullable
as String,user_id: null == user_id ? _self.user_id : user_id // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,transaction_type: null == transaction_type ? _self.transaction_type : transaction_type // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,risk_score: null == risk_score ? _self.risk_score : risk_score // ignore: cast_nullable_to_non_nullable
as double,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,to_account_id: freezed == to_account_id ? _self.to_account_id : to_account_id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionModel].
extension TransactionModelPatterns on TransactionModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionModel value)  $default,){
final _that = this;
switch (_that) {
case _TransactionModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionModel value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String account_id,  String user_id,  double amount,  String transaction_type,  String category,  String description,  String status,  double risk_score,  DateTime created_at,  String? to_account_id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that.id,_that.account_id,_that.user_id,_that.amount,_that.transaction_type,_that.category,_that.description,_that.status,_that.risk_score,_that.created_at,_that.to_account_id);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String account_id,  String user_id,  double amount,  String transaction_type,  String category,  String description,  String status,  double risk_score,  DateTime created_at,  String? to_account_id)  $default,) {final _that = this;
switch (_that) {
case _TransactionModel():
return $default(_that.id,_that.account_id,_that.user_id,_that.amount,_that.transaction_type,_that.category,_that.description,_that.status,_that.risk_score,_that.created_at,_that.to_account_id);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String account_id,  String user_id,  double amount,  String transaction_type,  String category,  String description,  String status,  double risk_score,  DateTime created_at,  String? to_account_id)?  $default,) {final _that = this;
switch (_that) {
case _TransactionModel() when $default != null:
return $default(_that.id,_that.account_id,_that.user_id,_that.amount,_that.transaction_type,_that.category,_that.description,_that.status,_that.risk_score,_that.created_at,_that.to_account_id);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TransactionModel extends TransactionModel {
  const _TransactionModel({required this.id, required this.account_id, required this.user_id, required this.amount, required this.transaction_type, required this.category, required this.description, required this.status, required this.risk_score, required this.created_at, this.to_account_id}): super._();
  factory _TransactionModel.fromJson(Map<String, dynamic> json) => _$TransactionModelFromJson(json);

@override final  String id;
@override final  String account_id;
@override final  String user_id;
@override final  double amount;
@override final  String transaction_type;
@override final  String category;
@override final  String description;
@override final  String status;
@override final  double risk_score;
@override final  DateTime created_at;
@override final  String? to_account_id;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionModelCopyWith<_TransactionModel> get copyWith => __$TransactionModelCopyWithImpl<_TransactionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TransactionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.account_id, account_id) || other.account_id == account_id)&&(identical(other.user_id, user_id) || other.user_id == user_id)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.transaction_type, transaction_type) || other.transaction_type == transaction_type)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.status, status) || other.status == status)&&(identical(other.risk_score, risk_score) || other.risk_score == risk_score)&&(identical(other.created_at, created_at) || other.created_at == created_at)&&(identical(other.to_account_id, to_account_id) || other.to_account_id == to_account_id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,account_id,user_id,amount,transaction_type,category,description,status,risk_score,created_at,to_account_id);

@override
String toString() {
  return 'TransactionModel(id: $id, account_id: $account_id, user_id: $user_id, amount: $amount, transaction_type: $transaction_type, category: $category, description: $description, status: $status, risk_score: $risk_score, created_at: $created_at, to_account_id: $to_account_id)';
}


}

/// @nodoc
abstract mixin class _$TransactionModelCopyWith<$Res> implements $TransactionModelCopyWith<$Res> {
  factory _$TransactionModelCopyWith(_TransactionModel value, $Res Function(_TransactionModel) _then) = __$TransactionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String account_id, String user_id, double amount, String transaction_type, String category, String description, String status, double risk_score, DateTime created_at, String? to_account_id
});




}
/// @nodoc
class __$TransactionModelCopyWithImpl<$Res>
    implements _$TransactionModelCopyWith<$Res> {
  __$TransactionModelCopyWithImpl(this._self, this._then);

  final _TransactionModel _self;
  final $Res Function(_TransactionModel) _then;

/// Create a copy of TransactionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? account_id = null,Object? user_id = null,Object? amount = null,Object? transaction_type = null,Object? category = null,Object? description = null,Object? status = null,Object? risk_score = null,Object? created_at = null,Object? to_account_id = freezed,}) {
  return _then(_TransactionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,account_id: null == account_id ? _self.account_id : account_id // ignore: cast_nullable_to_non_nullable
as String,user_id: null == user_id ? _self.user_id : user_id // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,transaction_type: null == transaction_type ? _self.transaction_type : transaction_type // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,risk_score: null == risk_score ? _self.risk_score : risk_score // ignore: cast_nullable_to_non_nullable
as double,created_at: null == created_at ? _self.created_at : created_at // ignore: cast_nullable_to_non_nullable
as DateTime,to_account_id: freezed == to_account_id ? _self.to_account_id : to_account_id // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SpendingAnalysisModel {

 int get period_months; double get total_spent; List<CategorySpendingModel> get categories;
/// Create a copy of SpendingAnalysisModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpendingAnalysisModelCopyWith<SpendingAnalysisModel> get copyWith => _$SpendingAnalysisModelCopyWithImpl<SpendingAnalysisModel>(this as SpendingAnalysisModel, _$identity);

  /// Serializes this SpendingAnalysisModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpendingAnalysisModel&&(identical(other.period_months, period_months) || other.period_months == period_months)&&(identical(other.total_spent, total_spent) || other.total_spent == total_spent)&&const DeepCollectionEquality().equals(other.categories, categories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,period_months,total_spent,const DeepCollectionEquality().hash(categories));

@override
String toString() {
  return 'SpendingAnalysisModel(period_months: $period_months, total_spent: $total_spent, categories: $categories)';
}


}

/// @nodoc
abstract mixin class $SpendingAnalysisModelCopyWith<$Res>  {
  factory $SpendingAnalysisModelCopyWith(SpendingAnalysisModel value, $Res Function(SpendingAnalysisModel) _then) = _$SpendingAnalysisModelCopyWithImpl;
@useResult
$Res call({
 int period_months, double total_spent, List<CategorySpendingModel> categories
});




}
/// @nodoc
class _$SpendingAnalysisModelCopyWithImpl<$Res>
    implements $SpendingAnalysisModelCopyWith<$Res> {
  _$SpendingAnalysisModelCopyWithImpl(this._self, this._then);

  final SpendingAnalysisModel _self;
  final $Res Function(SpendingAnalysisModel) _then;

/// Create a copy of SpendingAnalysisModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period_months = null,Object? total_spent = null,Object? categories = null,}) {
  return _then(_self.copyWith(
period_months: null == period_months ? _self.period_months : period_months // ignore: cast_nullable_to_non_nullable
as int,total_spent: null == total_spent ? _self.total_spent : total_spent // ignore: cast_nullable_to_non_nullable
as double,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategorySpendingModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [SpendingAnalysisModel].
extension SpendingAnalysisModelPatterns on SpendingAnalysisModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpendingAnalysisModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpendingAnalysisModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpendingAnalysisModel value)  $default,){
final _that = this;
switch (_that) {
case _SpendingAnalysisModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpendingAnalysisModel value)?  $default,){
final _that = this;
switch (_that) {
case _SpendingAnalysisModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int period_months,  double total_spent,  List<CategorySpendingModel> categories)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpendingAnalysisModel() when $default != null:
return $default(_that.period_months,_that.total_spent,_that.categories);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int period_months,  double total_spent,  List<CategorySpendingModel> categories)  $default,) {final _that = this;
switch (_that) {
case _SpendingAnalysisModel():
return $default(_that.period_months,_that.total_spent,_that.categories);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int period_months,  double total_spent,  List<CategorySpendingModel> categories)?  $default,) {final _that = this;
switch (_that) {
case _SpendingAnalysisModel() when $default != null:
return $default(_that.period_months,_that.total_spent,_that.categories);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpendingAnalysisModel extends SpendingAnalysisModel {
  const _SpendingAnalysisModel({required this.period_months, required this.total_spent, required final  List<CategorySpendingModel> categories}): _categories = categories,super._();
  factory _SpendingAnalysisModel.fromJson(Map<String, dynamic> json) => _$SpendingAnalysisModelFromJson(json);

@override final  int period_months;
@override final  double total_spent;
 final  List<CategorySpendingModel> _categories;
@override List<CategorySpendingModel> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}


/// Create a copy of SpendingAnalysisModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpendingAnalysisModelCopyWith<_SpendingAnalysisModel> get copyWith => __$SpendingAnalysisModelCopyWithImpl<_SpendingAnalysisModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpendingAnalysisModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpendingAnalysisModel&&(identical(other.period_months, period_months) || other.period_months == period_months)&&(identical(other.total_spent, total_spent) || other.total_spent == total_spent)&&const DeepCollectionEquality().equals(other._categories, _categories));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,period_months,total_spent,const DeepCollectionEquality().hash(_categories));

@override
String toString() {
  return 'SpendingAnalysisModel(period_months: $period_months, total_spent: $total_spent, categories: $categories)';
}


}

/// @nodoc
abstract mixin class _$SpendingAnalysisModelCopyWith<$Res> implements $SpendingAnalysisModelCopyWith<$Res> {
  factory _$SpendingAnalysisModelCopyWith(_SpendingAnalysisModel value, $Res Function(_SpendingAnalysisModel) _then) = __$SpendingAnalysisModelCopyWithImpl;
@override @useResult
$Res call({
 int period_months, double total_spent, List<CategorySpendingModel> categories
});




}
/// @nodoc
class __$SpendingAnalysisModelCopyWithImpl<$Res>
    implements _$SpendingAnalysisModelCopyWith<$Res> {
  __$SpendingAnalysisModelCopyWithImpl(this._self, this._then);

  final _SpendingAnalysisModel _self;
  final $Res Function(_SpendingAnalysisModel) _then;

/// Create a copy of SpendingAnalysisModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period_months = null,Object? total_spent = null,Object? categories = null,}) {
  return _then(_SpendingAnalysisModel(
period_months: null == period_months ? _self.period_months : period_months // ignore: cast_nullable_to_non_nullable
as int,total_spent: null == total_spent ? _self.total_spent : total_spent // ignore: cast_nullable_to_non_nullable
as double,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategorySpendingModel>,
  ));
}


}


/// @nodoc
mixin _$CategorySpendingModel {

 String get category; double get total; int get count; double get average; double get percentage;
/// Create a copy of CategorySpendingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategorySpendingModelCopyWith<CategorySpendingModel> get copyWith => _$CategorySpendingModelCopyWithImpl<CategorySpendingModel>(this as CategorySpendingModel, _$identity);

  /// Serializes this CategorySpendingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategorySpendingModel&&(identical(other.category, category) || other.category == category)&&(identical(other.total, total) || other.total == total)&&(identical(other.count, count) || other.count == count)&&(identical(other.average, average) || other.average == average)&&(identical(other.percentage, percentage) || other.percentage == percentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,category,total,count,average,percentage);

@override
String toString() {
  return 'CategorySpendingModel(category: $category, total: $total, count: $count, average: $average, percentage: $percentage)';
}


}

/// @nodoc
abstract mixin class $CategorySpendingModelCopyWith<$Res>  {
  factory $CategorySpendingModelCopyWith(CategorySpendingModel value, $Res Function(CategorySpendingModel) _then) = _$CategorySpendingModelCopyWithImpl;
@useResult
$Res call({
 String category, double total, int count, double average, double percentage
});




}
/// @nodoc
class _$CategorySpendingModelCopyWithImpl<$Res>
    implements $CategorySpendingModelCopyWith<$Res> {
  _$CategorySpendingModelCopyWithImpl(this._self, this._then);

  final CategorySpendingModel _self;
  final $Res Function(CategorySpendingModel) _then;

/// Create a copy of CategorySpendingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? total = null,Object? count = null,Object? average = null,Object? percentage = null,}) {
  return _then(_self.copyWith(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,average: null == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as double,percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CategorySpendingModel].
extension CategorySpendingModelPatterns on CategorySpendingModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategorySpendingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategorySpendingModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategorySpendingModel value)  $default,){
final _that = this;
switch (_that) {
case _CategorySpendingModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategorySpendingModel value)?  $default,){
final _that = this;
switch (_that) {
case _CategorySpendingModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String category,  double total,  int count,  double average,  double percentage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategorySpendingModel() when $default != null:
return $default(_that.category,_that.total,_that.count,_that.average,_that.percentage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String category,  double total,  int count,  double average,  double percentage)  $default,) {final _that = this;
switch (_that) {
case _CategorySpendingModel():
return $default(_that.category,_that.total,_that.count,_that.average,_that.percentage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String category,  double total,  int count,  double average,  double percentage)?  $default,) {final _that = this;
switch (_that) {
case _CategorySpendingModel() when $default != null:
return $default(_that.category,_that.total,_that.count,_that.average,_that.percentage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CategorySpendingModel extends CategorySpendingModel {
  const _CategorySpendingModel({required this.category, required this.total, required this.count, required this.average, required this.percentage}): super._();
  factory _CategorySpendingModel.fromJson(Map<String, dynamic> json) => _$CategorySpendingModelFromJson(json);

@override final  String category;
@override final  double total;
@override final  int count;
@override final  double average;
@override final  double percentage;

/// Create a copy of CategorySpendingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategorySpendingModelCopyWith<_CategorySpendingModel> get copyWith => __$CategorySpendingModelCopyWithImpl<_CategorySpendingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CategorySpendingModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategorySpendingModel&&(identical(other.category, category) || other.category == category)&&(identical(other.total, total) || other.total == total)&&(identical(other.count, count) || other.count == count)&&(identical(other.average, average) || other.average == average)&&(identical(other.percentage, percentage) || other.percentage == percentage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,category,total,count,average,percentage);

@override
String toString() {
  return 'CategorySpendingModel(category: $category, total: $total, count: $count, average: $average, percentage: $percentage)';
}


}

/// @nodoc
abstract mixin class _$CategorySpendingModelCopyWith<$Res> implements $CategorySpendingModelCopyWith<$Res> {
  factory _$CategorySpendingModelCopyWith(_CategorySpendingModel value, $Res Function(_CategorySpendingModel) _then) = __$CategorySpendingModelCopyWithImpl;
@override @useResult
$Res call({
 String category, double total, int count, double average, double percentage
});




}
/// @nodoc
class __$CategorySpendingModelCopyWithImpl<$Res>
    implements _$CategorySpendingModelCopyWith<$Res> {
  __$CategorySpendingModelCopyWithImpl(this._self, this._then);

  final _CategorySpendingModel _self;
  final $Res Function(_CategorySpendingModel) _then;

/// Create a copy of CategorySpendingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? total = null,Object? count = null,Object? average = null,Object? percentage = null,}) {
  return _then(_CategorySpendingModel(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,average: null == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as double,percentage: null == percentage ? _self.percentage : percentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
