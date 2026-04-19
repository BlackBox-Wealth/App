// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wealth_activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WealthActivity {
  String get id;
  String get userId;
  String
      get type; // sip_setup, spending_optimization, tax_savings, financial_habits
  String get title;
  String get description;
  String get category; // savings, spending, portfolio, goals, emergency, taxes
  List<ActivityStep> get steps;
  String get status; // not_started, in_progress, completed, abandoned
  int get currentStepIndex; // Current step being worked on
  Map<String, dynamic> get data; // Step-specific form data
  DateTime get createdAt;
  DateTime? get startedAt;
  DateTime? get completedAt;
  String? get relatedActionId; // Links to a WealthAction if applicable
  bool get required; // Is this activity required to complete?
  int get estimatedMinutes;

  /// Create a copy of WealthActivity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WealthActivityCopyWith<WealthActivity> get copyWith =>
      _$WealthActivityCopyWithImpl<WealthActivity>(
          this as WealthActivity, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WealthActivity &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other.steps, steps) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.currentStepIndex, currentStepIndex) ||
                other.currentStepIndex == currentStepIndex) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.relatedActionId, relatedActionId) ||
                other.relatedActionId == relatedActionId) &&
            (identical(other.required, required) ||
                other.required == required) &&
            (identical(other.estimatedMinutes, estimatedMinutes) ||
                other.estimatedMinutes == estimatedMinutes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      type,
      title,
      description,
      category,
      const DeepCollectionEquality().hash(steps),
      status,
      currentStepIndex,
      const DeepCollectionEquality().hash(data),
      createdAt,
      startedAt,
      completedAt,
      relatedActionId,
      required,
      estimatedMinutes);

  @override
  String toString() {
    return 'WealthActivity(id: $id, userId: $userId, type: $type, title: $title, description: $description, category: $category, steps: $steps, status: $status, currentStepIndex: $currentStepIndex, data: $data, createdAt: $createdAt, startedAt: $startedAt, completedAt: $completedAt, relatedActionId: $relatedActionId, required: $required, estimatedMinutes: $estimatedMinutes)';
  }
}

/// @nodoc
abstract mixin class $WealthActivityCopyWith<$Res> {
  factory $WealthActivityCopyWith(
          WealthActivity value, $Res Function(WealthActivity) _then) =
      _$WealthActivityCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      String type,
      String title,
      String description,
      String category,
      List<ActivityStep> steps,
      String status,
      int currentStepIndex,
      Map<String, dynamic> data,
      DateTime createdAt,
      DateTime? startedAt,
      DateTime? completedAt,
      String? relatedActionId,
      bool required,
      int estimatedMinutes});
}

/// @nodoc
class _$WealthActivityCopyWithImpl<$Res>
    implements $WealthActivityCopyWith<$Res> {
  _$WealthActivityCopyWithImpl(this._self, this._then);

  final WealthActivity _self;
  final $Res Function(WealthActivity) _then;

  /// Create a copy of WealthActivity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? type = null,
    Object? title = null,
    Object? description = null,
    Object? category = null,
    Object? steps = null,
    Object? status = null,
    Object? currentStepIndex = null,
    Object? data = null,
    Object? createdAt = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? relatedActionId = freezed,
    Object? required = null,
    Object? estimatedMinutes = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      steps: null == steps
          ? _self.steps
          : steps // ignore: cast_nullable_to_non_nullable
              as List<ActivityStep>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      currentStepIndex: null == currentStepIndex
          ? _self.currentStepIndex
          : currentStepIndex // ignore: cast_nullable_to_non_nullable
              as int,
      data: null == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      startedAt: freezed == startedAt
          ? _self.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      relatedActionId: freezed == relatedActionId
          ? _self.relatedActionId
          : relatedActionId // ignore: cast_nullable_to_non_nullable
              as String?,
      required: null == required
          ? _self.required
          : required // ignore: cast_nullable_to_non_nullable
              as bool,
      estimatedMinutes: null == estimatedMinutes
          ? _self.estimatedMinutes
          : estimatedMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [WealthActivity].
extension WealthActivityPatterns on WealthActivity {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_WealthActivity value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WealthActivity() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_WealthActivity value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WealthActivity():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_WealthActivity value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WealthActivity() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String userId,
            String type,
            String title,
            String description,
            String category,
            List<ActivityStep> steps,
            String status,
            int currentStepIndex,
            Map<String, dynamic> data,
            DateTime createdAt,
            DateTime? startedAt,
            DateTime? completedAt,
            String? relatedActionId,
            bool required,
            int estimatedMinutes)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WealthActivity() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.type,
            _that.title,
            _that.description,
            _that.category,
            _that.steps,
            _that.status,
            _that.currentStepIndex,
            _that.data,
            _that.createdAt,
            _that.startedAt,
            _that.completedAt,
            _that.relatedActionId,
            _that.required,
            _that.estimatedMinutes);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String userId,
            String type,
            String title,
            String description,
            String category,
            List<ActivityStep> steps,
            String status,
            int currentStepIndex,
            Map<String, dynamic> data,
            DateTime createdAt,
            DateTime? startedAt,
            DateTime? completedAt,
            String? relatedActionId,
            bool required,
            int estimatedMinutes)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WealthActivity():
        return $default(
            _that.id,
            _that.userId,
            _that.type,
            _that.title,
            _that.description,
            _that.category,
            _that.steps,
            _that.status,
            _that.currentStepIndex,
            _that.data,
            _that.createdAt,
            _that.startedAt,
            _that.completedAt,
            _that.relatedActionId,
            _that.required,
            _that.estimatedMinutes);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String userId,
            String type,
            String title,
            String description,
            String category,
            List<ActivityStep> steps,
            String status,
            int currentStepIndex,
            Map<String, dynamic> data,
            DateTime createdAt,
            DateTime? startedAt,
            DateTime? completedAt,
            String? relatedActionId,
            bool required,
            int estimatedMinutes)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WealthActivity() when $default != null:
        return $default(
            _that.id,
            _that.userId,
            _that.type,
            _that.title,
            _that.description,
            _that.category,
            _that.steps,
            _that.status,
            _that.currentStepIndex,
            _that.data,
            _that.createdAt,
            _that.startedAt,
            _that.completedAt,
            _that.relatedActionId,
            _that.required,
            _that.estimatedMinutes);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _WealthActivity extends WealthActivity {
  const _WealthActivity(
      {required this.id,
      required this.userId,
      required this.type,
      required this.title,
      required this.description,
      required this.category,
      required final List<ActivityStep> steps,
      required this.status,
      required this.currentStepIndex,
      required final Map<String, dynamic> data,
      required this.createdAt,
      required this.startedAt,
      required this.completedAt,
      required this.relatedActionId,
      required this.required,
      required this.estimatedMinutes})
      : _steps = steps,
        _data = data,
        super._();

  @override
  final String id;
  @override
  final String userId;
  @override
  final String type;
// sip_setup, spending_optimization, tax_savings, financial_habits
  @override
  final String title;
  @override
  final String description;
  @override
  final String category;
// savings, spending, portfolio, goals, emergency, taxes
  final List<ActivityStep> _steps;
// savings, spending, portfolio, goals, emergency, taxes
  @override
  List<ActivityStep> get steps {
    if (_steps is EqualUnmodifiableListView) return _steps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_steps);
  }

  @override
  final String status;
// not_started, in_progress, completed, abandoned
  @override
  final int currentStepIndex;
// Current step being worked on
  final Map<String, dynamic> _data;
// Current step being worked on
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

// Step-specific form data
  @override
  final DateTime createdAt;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  @override
  final String? relatedActionId;
// Links to a WealthAction if applicable
  @override
  final bool required;
// Is this activity required to complete?
  @override
  final int estimatedMinutes;

  /// Create a copy of WealthActivity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WealthActivityCopyWith<_WealthActivity> get copyWith =>
      __$WealthActivityCopyWithImpl<_WealthActivity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WealthActivity &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._steps, _steps) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.currentStepIndex, currentStepIndex) ||
                other.currentStepIndex == currentStepIndex) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.relatedActionId, relatedActionId) ||
                other.relatedActionId == relatedActionId) &&
            (identical(other.required, required) ||
                other.required == required) &&
            (identical(other.estimatedMinutes, estimatedMinutes) ||
                other.estimatedMinutes == estimatedMinutes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      type,
      title,
      description,
      category,
      const DeepCollectionEquality().hash(_steps),
      status,
      currentStepIndex,
      const DeepCollectionEquality().hash(_data),
      createdAt,
      startedAt,
      completedAt,
      relatedActionId,
      required,
      estimatedMinutes);

  @override
  String toString() {
    return 'WealthActivity(id: $id, userId: $userId, type: $type, title: $title, description: $description, category: $category, steps: $steps, status: $status, currentStepIndex: $currentStepIndex, data: $data, createdAt: $createdAt, startedAt: $startedAt, completedAt: $completedAt, relatedActionId: $relatedActionId, required: $required, estimatedMinutes: $estimatedMinutes)';
  }
}

/// @nodoc
abstract mixin class _$WealthActivityCopyWith<$Res>
    implements $WealthActivityCopyWith<$Res> {
  factory _$WealthActivityCopyWith(
          _WealthActivity value, $Res Function(_WealthActivity) _then) =
      __$WealthActivityCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String type,
      String title,
      String description,
      String category,
      List<ActivityStep> steps,
      String status,
      int currentStepIndex,
      Map<String, dynamic> data,
      DateTime createdAt,
      DateTime? startedAt,
      DateTime? completedAt,
      String? relatedActionId,
      bool required,
      int estimatedMinutes});
}

/// @nodoc
class __$WealthActivityCopyWithImpl<$Res>
    implements _$WealthActivityCopyWith<$Res> {
  __$WealthActivityCopyWithImpl(this._self, this._then);

  final _WealthActivity _self;
  final $Res Function(_WealthActivity) _then;

  /// Create a copy of WealthActivity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? type = null,
    Object? title = null,
    Object? description = null,
    Object? category = null,
    Object? steps = null,
    Object? status = null,
    Object? currentStepIndex = null,
    Object? data = null,
    Object? createdAt = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? relatedActionId = freezed,
    Object? required = null,
    Object? estimatedMinutes = null,
  }) {
    return _then(_WealthActivity(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _self.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      steps: null == steps
          ? _self._steps
          : steps // ignore: cast_nullable_to_non_nullable
              as List<ActivityStep>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      currentStepIndex: null == currentStepIndex
          ? _self.currentStepIndex
          : currentStepIndex // ignore: cast_nullable_to_non_nullable
              as int,
      data: null == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      startedAt: freezed == startedAt
          ? _self.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _self.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      relatedActionId: freezed == relatedActionId
          ? _self.relatedActionId
          : relatedActionId // ignore: cast_nullable_to_non_nullable
              as String?,
      required: null == required
          ? _self.required
          : required // ignore: cast_nullable_to_non_nullable
              as bool,
      estimatedMinutes: null == estimatedMinutes
          ? _self.estimatedMinutes
          : estimatedMinutes // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$ActivityStep {
  int get index; // 0-based step number
  String get title;
  String get description;
  String get type; // input_form, selection, confirmation, summary
  Map<String, dynamic> get fields; // Form fields or options
  bool get required; // Must complete this step?
  String? get helpText;
  String? get icon;

  /// Create a copy of ActivityStep
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivityStepCopyWith<ActivityStep> get copyWith =>
      _$ActivityStepCopyWithImpl<ActivityStep>(
          this as ActivityStep, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivityStep &&
            (identical(other.index, index) || other.index == index) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other.fields, fields) &&
            (identical(other.required, required) ||
                other.required == required) &&
            (identical(other.helpText, helpText) ||
                other.helpText == helpText) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index, title, description, type,
      const DeepCollectionEquality().hash(fields), required, helpText, icon);

  @override
  String toString() {
    return 'ActivityStep(index: $index, title: $title, description: $description, type: $type, fields: $fields, required: $required, helpText: $helpText, icon: $icon)';
  }
}

/// @nodoc
abstract mixin class $ActivityStepCopyWith<$Res> {
  factory $ActivityStepCopyWith(
          ActivityStep value, $Res Function(ActivityStep) _then) =
      _$ActivityStepCopyWithImpl;
  @useResult
  $Res call(
      {int index,
      String title,
      String description,
      String type,
      Map<String, dynamic> fields,
      bool required,
      String? helpText,
      String? icon});
}

/// @nodoc
class _$ActivityStepCopyWithImpl<$Res> implements $ActivityStepCopyWith<$Res> {
  _$ActivityStepCopyWithImpl(this._self, this._then);

  final ActivityStep _self;
  final $Res Function(ActivityStep) _then;

  /// Create a copy of ActivityStep
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? index = null,
    Object? title = null,
    Object? description = null,
    Object? type = null,
    Object? fields = null,
    Object? required = null,
    Object? helpText = freezed,
    Object? icon = freezed,
  }) {
    return _then(_self.copyWith(
      index: null == index
          ? _self.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      fields: null == fields
          ? _self.fields
          : fields // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      required: null == required
          ? _self.required
          : required // ignore: cast_nullable_to_non_nullable
              as bool,
      helpText: freezed == helpText
          ? _self.helpText
          : helpText // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ActivityStep].
extension ActivityStepPatterns on ActivityStep {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ActivityStep value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActivityStep() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ActivityStep value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityStep():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ActivityStep value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityStep() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            int index,
            String title,
            String description,
            String type,
            Map<String, dynamic> fields,
            bool required,
            String? helpText,
            String? icon)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActivityStep() when $default != null:
        return $default(_that.index, _that.title, _that.description, _that.type,
            _that.fields, _that.required, _that.helpText, _that.icon);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            int index,
            String title,
            String description,
            String type,
            Map<String, dynamic> fields,
            bool required,
            String? helpText,
            String? icon)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityStep():
        return $default(_that.index, _that.title, _that.description, _that.type,
            _that.fields, _that.required, _that.helpText, _that.icon);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            int index,
            String title,
            String description,
            String type,
            Map<String, dynamic> fields,
            bool required,
            String? helpText,
            String? icon)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityStep() when $default != null:
        return $default(_that.index, _that.title, _that.description, _that.type,
            _that.fields, _that.required, _that.helpText, _that.icon);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ActivityStep extends ActivityStep {
  const _ActivityStep(
      {required this.index,
      required this.title,
      required this.description,
      required this.type,
      required final Map<String, dynamic> fields,
      required this.required,
      required this.helpText,
      required this.icon})
      : _fields = fields,
        super._();

  @override
  final int index;
// 0-based step number
  @override
  final String title;
  @override
  final String description;
  @override
  final String type;
// input_form, selection, confirmation, summary
  final Map<String, dynamic> _fields;
// input_form, selection, confirmation, summary
  @override
  Map<String, dynamic> get fields {
    if (_fields is EqualUnmodifiableMapView) return _fields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_fields);
  }

// Form fields or options
  @override
  final bool required;
// Must complete this step?
  @override
  final String? helpText;
  @override
  final String? icon;

  /// Create a copy of ActivityStep
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ActivityStepCopyWith<_ActivityStep> get copyWith =>
      __$ActivityStepCopyWithImpl<_ActivityStep>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ActivityStep &&
            (identical(other.index, index) || other.index == index) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._fields, _fields) &&
            (identical(other.required, required) ||
                other.required == required) &&
            (identical(other.helpText, helpText) ||
                other.helpText == helpText) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index, title, description, type,
      const DeepCollectionEquality().hash(_fields), required, helpText, icon);

  @override
  String toString() {
    return 'ActivityStep(index: $index, title: $title, description: $description, type: $type, fields: $fields, required: $required, helpText: $helpText, icon: $icon)';
  }
}

/// @nodoc
abstract mixin class _$ActivityStepCopyWith<$Res>
    implements $ActivityStepCopyWith<$Res> {
  factory _$ActivityStepCopyWith(
          _ActivityStep value, $Res Function(_ActivityStep) _then) =
      __$ActivityStepCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int index,
      String title,
      String description,
      String type,
      Map<String, dynamic> fields,
      bool required,
      String? helpText,
      String? icon});
}

/// @nodoc
class __$ActivityStepCopyWithImpl<$Res>
    implements _$ActivityStepCopyWith<$Res> {
  __$ActivityStepCopyWithImpl(this._self, this._then);

  final _ActivityStep _self;
  final $Res Function(_ActivityStep) _then;

  /// Create a copy of ActivityStep
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? index = null,
    Object? title = null,
    Object? description = null,
    Object? type = null,
    Object? fields = null,
    Object? required = null,
    Object? helpText = freezed,
    Object? icon = freezed,
  }) {
    return _then(_ActivityStep(
      index: null == index
          ? _self.index
          : index // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      fields: null == fields
          ? _self._fields
          : fields // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      required: null == required
          ? _self.required
          : required // ignore: cast_nullable_to_non_nullable
              as bool,
      helpText: freezed == helpText
          ? _self.helpText
          : helpText // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _self.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$ActivityProgress {
  String get activityId;
  String get userId;
  int get currentStep;
  Map<String, dynamic> get completedSteps; // Map of step index to responses
  DateTime get startedAt;
  DateTime? get lastUpdatedAt;
  bool get abandoned;

  /// Create a copy of ActivityProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivityProgressCopyWith<ActivityProgress> get copyWith =>
      _$ActivityProgressCopyWithImpl<ActivityProgress>(
          this as ActivityProgress, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivityProgress &&
            (identical(other.activityId, activityId) ||
                other.activityId == activityId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.currentStep, currentStep) ||
                other.currentStep == currentStep) &&
            const DeepCollectionEquality()
                .equals(other.completedSteps, completedSteps) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.lastUpdatedAt, lastUpdatedAt) ||
                other.lastUpdatedAt == lastUpdatedAt) &&
            (identical(other.abandoned, abandoned) ||
                other.abandoned == abandoned));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      activityId,
      userId,
      currentStep,
      const DeepCollectionEquality().hash(completedSteps),
      startedAt,
      lastUpdatedAt,
      abandoned);

  @override
  String toString() {
    return 'ActivityProgress(activityId: $activityId, userId: $userId, currentStep: $currentStep, completedSteps: $completedSteps, startedAt: $startedAt, lastUpdatedAt: $lastUpdatedAt, abandoned: $abandoned)';
  }
}

/// @nodoc
abstract mixin class $ActivityProgressCopyWith<$Res> {
  factory $ActivityProgressCopyWith(
          ActivityProgress value, $Res Function(ActivityProgress) _then) =
      _$ActivityProgressCopyWithImpl;
  @useResult
  $Res call(
      {String activityId,
      String userId,
      int currentStep,
      Map<String, dynamic> completedSteps,
      DateTime startedAt,
      DateTime? lastUpdatedAt,
      bool abandoned});
}

/// @nodoc
class _$ActivityProgressCopyWithImpl<$Res>
    implements $ActivityProgressCopyWith<$Res> {
  _$ActivityProgressCopyWithImpl(this._self, this._then);

  final ActivityProgress _self;
  final $Res Function(ActivityProgress) _then;

  /// Create a copy of ActivityProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityId = null,
    Object? userId = null,
    Object? currentStep = null,
    Object? completedSteps = null,
    Object? startedAt = null,
    Object? lastUpdatedAt = freezed,
    Object? abandoned = null,
  }) {
    return _then(_self.copyWith(
      activityId: null == activityId
          ? _self.activityId
          : activityId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      currentStep: null == currentStep
          ? _self.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int,
      completedSteps: null == completedSteps
          ? _self.completedSteps
          : completedSteps // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      startedAt: null == startedAt
          ? _self.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastUpdatedAt: freezed == lastUpdatedAt
          ? _self.lastUpdatedAt
          : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      abandoned: null == abandoned
          ? _self.abandoned
          : abandoned // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [ActivityProgress].
extension ActivityProgressPatterns on ActivityProgress {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ActivityProgress value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActivityProgress() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_ActivityProgress value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityProgress():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ActivityProgress value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityProgress() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String activityId,
            String userId,
            int currentStep,
            Map<String, dynamic> completedSteps,
            DateTime startedAt,
            DateTime? lastUpdatedAt,
            bool abandoned)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActivityProgress() when $default != null:
        return $default(
            _that.activityId,
            _that.userId,
            _that.currentStep,
            _that.completedSteps,
            _that.startedAt,
            _that.lastUpdatedAt,
            _that.abandoned);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String activityId,
            String userId,
            int currentStep,
            Map<String, dynamic> completedSteps,
            DateTime startedAt,
            DateTime? lastUpdatedAt,
            bool abandoned)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityProgress():
        return $default(
            _that.activityId,
            _that.userId,
            _that.currentStep,
            _that.completedSteps,
            _that.startedAt,
            _that.lastUpdatedAt,
            _that.abandoned);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String activityId,
            String userId,
            int currentStep,
            Map<String, dynamic> completedSteps,
            DateTime startedAt,
            DateTime? lastUpdatedAt,
            bool abandoned)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityProgress() when $default != null:
        return $default(
            _that.activityId,
            _that.userId,
            _that.currentStep,
            _that.completedSteps,
            _that.startedAt,
            _that.lastUpdatedAt,
            _that.abandoned);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ActivityProgress extends ActivityProgress {
  const _ActivityProgress(
      {required this.activityId,
      required this.userId,
      required this.currentStep,
      required final Map<String, dynamic> completedSteps,
      required this.startedAt,
      required this.lastUpdatedAt,
      required this.abandoned})
      : _completedSteps = completedSteps,
        super._();

  @override
  final String activityId;
  @override
  final String userId;
  @override
  final int currentStep;
  final Map<String, dynamic> _completedSteps;
  @override
  Map<String, dynamic> get completedSteps {
    if (_completedSteps is EqualUnmodifiableMapView) return _completedSteps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_completedSteps);
  }

// Map of step index to responses
  @override
  final DateTime startedAt;
  @override
  final DateTime? lastUpdatedAt;
  @override
  final bool abandoned;

  /// Create a copy of ActivityProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ActivityProgressCopyWith<_ActivityProgress> get copyWith =>
      __$ActivityProgressCopyWithImpl<_ActivityProgress>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ActivityProgress &&
            (identical(other.activityId, activityId) ||
                other.activityId == activityId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.currentStep, currentStep) ||
                other.currentStep == currentStep) &&
            const DeepCollectionEquality()
                .equals(other._completedSteps, _completedSteps) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.lastUpdatedAt, lastUpdatedAt) ||
                other.lastUpdatedAt == lastUpdatedAt) &&
            (identical(other.abandoned, abandoned) ||
                other.abandoned == abandoned));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      activityId,
      userId,
      currentStep,
      const DeepCollectionEquality().hash(_completedSteps),
      startedAt,
      lastUpdatedAt,
      abandoned);

  @override
  String toString() {
    return 'ActivityProgress(activityId: $activityId, userId: $userId, currentStep: $currentStep, completedSteps: $completedSteps, startedAt: $startedAt, lastUpdatedAt: $lastUpdatedAt, abandoned: $abandoned)';
  }
}

/// @nodoc
abstract mixin class _$ActivityProgressCopyWith<$Res>
    implements $ActivityProgressCopyWith<$Res> {
  factory _$ActivityProgressCopyWith(
          _ActivityProgress value, $Res Function(_ActivityProgress) _then) =
      __$ActivityProgressCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String activityId,
      String userId,
      int currentStep,
      Map<String, dynamic> completedSteps,
      DateTime startedAt,
      DateTime? lastUpdatedAt,
      bool abandoned});
}

/// @nodoc
class __$ActivityProgressCopyWithImpl<$Res>
    implements _$ActivityProgressCopyWith<$Res> {
  __$ActivityProgressCopyWithImpl(this._self, this._then);

  final _ActivityProgress _self;
  final $Res Function(_ActivityProgress) _then;

  /// Create a copy of ActivityProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? activityId = null,
    Object? userId = null,
    Object? currentStep = null,
    Object? completedSteps = null,
    Object? startedAt = null,
    Object? lastUpdatedAt = freezed,
    Object? abandoned = null,
  }) {
    return _then(_ActivityProgress(
      activityId: null == activityId
          ? _self.activityId
          : activityId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      currentStep: null == currentStep
          ? _self.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int,
      completedSteps: null == completedSteps
          ? _self._completedSteps
          : completedSteps // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      startedAt: null == startedAt
          ? _self.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastUpdatedAt: freezed == lastUpdatedAt
          ? _self.lastUpdatedAt
          : lastUpdatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      abandoned: null == abandoned
          ? _self.abandoned
          : abandoned // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
