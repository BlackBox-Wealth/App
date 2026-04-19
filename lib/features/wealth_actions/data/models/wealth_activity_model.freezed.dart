// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wealth_activity_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WealthActivityModel {
  String get id;
  String get userId;
  String get type;
  String get title;
  String get description;
  String get category;
  List<ActivityStepModel> get steps;
  String get status;
  int get currentStepIndex;
  Map<String, dynamic> get data;
  DateTime get createdAt;
  DateTime? get startedAt;
  DateTime? get completedAt;
  String? get relatedActionId;
  bool get required;
  int get estimatedMinutes;

  /// Create a copy of WealthActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WealthActivityModelCopyWith<WealthActivityModel> get copyWith =>
      _$WealthActivityModelCopyWithImpl<WealthActivityModel>(
          this as WealthActivityModel, _$identity);

  /// Serializes this WealthActivityModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WealthActivityModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'WealthActivityModel(id: $id, userId: $userId, type: $type, title: $title, description: $description, category: $category, steps: $steps, status: $status, currentStepIndex: $currentStepIndex, data: $data, createdAt: $createdAt, startedAt: $startedAt, completedAt: $completedAt, relatedActionId: $relatedActionId, required: $required, estimatedMinutes: $estimatedMinutes)';
  }
}

/// @nodoc
abstract mixin class $WealthActivityModelCopyWith<$Res> {
  factory $WealthActivityModelCopyWith(
          WealthActivityModel value, $Res Function(WealthActivityModel) _then) =
      _$WealthActivityModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      String type,
      String title,
      String description,
      String category,
      List<ActivityStepModel> steps,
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
class _$WealthActivityModelCopyWithImpl<$Res>
    implements $WealthActivityModelCopyWith<$Res> {
  _$WealthActivityModelCopyWithImpl(this._self, this._then);

  final WealthActivityModel _self;
  final $Res Function(WealthActivityModel) _then;

  /// Create a copy of WealthActivityModel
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
              as List<ActivityStepModel>,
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

/// Adds pattern-matching-related methods to [WealthActivityModel].
extension WealthActivityModelPatterns on WealthActivityModel {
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
    TResult Function(_WealthActivityModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _WealthActivityModel() when $default != null:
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
    TResult Function(_WealthActivityModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WealthActivityModel():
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
    TResult? Function(_WealthActivityModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _WealthActivityModel() when $default != null:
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
            List<ActivityStepModel> steps,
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
      case _WealthActivityModel() when $default != null:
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
            List<ActivityStepModel> steps,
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
      case _WealthActivityModel():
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
            List<ActivityStepModel> steps,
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
      case _WealthActivityModel() when $default != null:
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
@JsonSerializable()
class _WealthActivityModel implements WealthActivityModel {
  const _WealthActivityModel(
      {required this.id,
      required this.userId,
      required this.type,
      required this.title,
      required this.description,
      required this.category,
      required final List<ActivityStepModel> steps,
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
        _data = data;
  factory _WealthActivityModel.fromJson(Map<String, dynamic> json) =>
      _$WealthActivityModelFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String type;
  @override
  final String title;
  @override
  final String description;
  @override
  final String category;
  final List<ActivityStepModel> _steps;
  @override
  List<ActivityStepModel> get steps {
    if (_steps is EqualUnmodifiableListView) return _steps;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_steps);
  }

  @override
  final String status;
  @override
  final int currentStepIndex;
  final Map<String, dynamic> _data;
  @override
  Map<String, dynamic> get data {
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_data);
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  @override
  final String? relatedActionId;
  @override
  final bool required;
  @override
  final int estimatedMinutes;

  /// Create a copy of WealthActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WealthActivityModelCopyWith<_WealthActivityModel> get copyWith =>
      __$WealthActivityModelCopyWithImpl<_WealthActivityModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$WealthActivityModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WealthActivityModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'WealthActivityModel(id: $id, userId: $userId, type: $type, title: $title, description: $description, category: $category, steps: $steps, status: $status, currentStepIndex: $currentStepIndex, data: $data, createdAt: $createdAt, startedAt: $startedAt, completedAt: $completedAt, relatedActionId: $relatedActionId, required: $required, estimatedMinutes: $estimatedMinutes)';
  }
}

/// @nodoc
abstract mixin class _$WealthActivityModelCopyWith<$Res>
    implements $WealthActivityModelCopyWith<$Res> {
  factory _$WealthActivityModelCopyWith(_WealthActivityModel value,
          $Res Function(_WealthActivityModel) _then) =
      __$WealthActivityModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String type,
      String title,
      String description,
      String category,
      List<ActivityStepModel> steps,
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
class __$WealthActivityModelCopyWithImpl<$Res>
    implements _$WealthActivityModelCopyWith<$Res> {
  __$WealthActivityModelCopyWithImpl(this._self, this._then);

  final _WealthActivityModel _self;
  final $Res Function(_WealthActivityModel) _then;

  /// Create a copy of WealthActivityModel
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
    return _then(_WealthActivityModel(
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
              as List<ActivityStepModel>,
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
mixin _$ActivityStepModel {
  int get index;
  String get title;
  String get description;
  String get type;
  Map<String, dynamic> get fields;
  bool get required;
  String? get helpText;
  String? get icon;

  /// Create a copy of ActivityStepModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivityStepModelCopyWith<ActivityStepModel> get copyWith =>
      _$ActivityStepModelCopyWithImpl<ActivityStepModel>(
          this as ActivityStepModel, _$identity);

  /// Serializes this ActivityStepModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivityStepModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, index, title, description, type,
      const DeepCollectionEquality().hash(fields), required, helpText, icon);

  @override
  String toString() {
    return 'ActivityStepModel(index: $index, title: $title, description: $description, type: $type, fields: $fields, required: $required, helpText: $helpText, icon: $icon)';
  }
}

/// @nodoc
abstract mixin class $ActivityStepModelCopyWith<$Res> {
  factory $ActivityStepModelCopyWith(
          ActivityStepModel value, $Res Function(ActivityStepModel) _then) =
      _$ActivityStepModelCopyWithImpl;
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
class _$ActivityStepModelCopyWithImpl<$Res>
    implements $ActivityStepModelCopyWith<$Res> {
  _$ActivityStepModelCopyWithImpl(this._self, this._then);

  final ActivityStepModel _self;
  final $Res Function(ActivityStepModel) _then;

  /// Create a copy of ActivityStepModel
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

/// Adds pattern-matching-related methods to [ActivityStepModel].
extension ActivityStepModelPatterns on ActivityStepModel {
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
    TResult Function(_ActivityStepModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActivityStepModel() when $default != null:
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
    TResult Function(_ActivityStepModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityStepModel():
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
    TResult? Function(_ActivityStepModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityStepModel() when $default != null:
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
      case _ActivityStepModel() when $default != null:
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
      case _ActivityStepModel():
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
      case _ActivityStepModel() when $default != null:
        return $default(_that.index, _that.title, _that.description, _that.type,
            _that.fields, _that.required, _that.helpText, _that.icon);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ActivityStepModel implements ActivityStepModel {
  const _ActivityStepModel(
      {required this.index,
      required this.title,
      required this.description,
      required this.type,
      required final Map<String, dynamic> fields,
      required this.required,
      required this.helpText,
      required this.icon})
      : _fields = fields;
  factory _ActivityStepModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityStepModelFromJson(json);

  @override
  final int index;
  @override
  final String title;
  @override
  final String description;
  @override
  final String type;
  final Map<String, dynamic> _fields;
  @override
  Map<String, dynamic> get fields {
    if (_fields is EqualUnmodifiableMapView) return _fields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_fields);
  }

  @override
  final bool required;
  @override
  final String? helpText;
  @override
  final String? icon;

  /// Create a copy of ActivityStepModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ActivityStepModelCopyWith<_ActivityStepModel> get copyWith =>
      __$ActivityStepModelCopyWithImpl<_ActivityStepModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ActivityStepModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ActivityStepModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, index, title, description, type,
      const DeepCollectionEquality().hash(_fields), required, helpText, icon);

  @override
  String toString() {
    return 'ActivityStepModel(index: $index, title: $title, description: $description, type: $type, fields: $fields, required: $required, helpText: $helpText, icon: $icon)';
  }
}

/// @nodoc
abstract mixin class _$ActivityStepModelCopyWith<$Res>
    implements $ActivityStepModelCopyWith<$Res> {
  factory _$ActivityStepModelCopyWith(
          _ActivityStepModel value, $Res Function(_ActivityStepModel) _then) =
      __$ActivityStepModelCopyWithImpl;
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
class __$ActivityStepModelCopyWithImpl<$Res>
    implements _$ActivityStepModelCopyWith<$Res> {
  __$ActivityStepModelCopyWithImpl(this._self, this._then);

  final _ActivityStepModel _self;
  final $Res Function(_ActivityStepModel) _then;

  /// Create a copy of ActivityStepModel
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
    return _then(_ActivityStepModel(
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
mixin _$ActivityProgressModel {
  String get activityId;
  String get userId;
  int get currentStep;
  Map<String, dynamic> get completedSteps;
  DateTime get startedAt;
  DateTime? get lastUpdatedAt;
  bool get abandoned;

  /// Create a copy of ActivityProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivityProgressModelCopyWith<ActivityProgressModel> get copyWith =>
      _$ActivityProgressModelCopyWithImpl<ActivityProgressModel>(
          this as ActivityProgressModel, _$identity);

  /// Serializes this ActivityProgressModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivityProgressModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'ActivityProgressModel(activityId: $activityId, userId: $userId, currentStep: $currentStep, completedSteps: $completedSteps, startedAt: $startedAt, lastUpdatedAt: $lastUpdatedAt, abandoned: $abandoned)';
  }
}

/// @nodoc
abstract mixin class $ActivityProgressModelCopyWith<$Res> {
  factory $ActivityProgressModelCopyWith(ActivityProgressModel value,
          $Res Function(ActivityProgressModel) _then) =
      _$ActivityProgressModelCopyWithImpl;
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
class _$ActivityProgressModelCopyWithImpl<$Res>
    implements $ActivityProgressModelCopyWith<$Res> {
  _$ActivityProgressModelCopyWithImpl(this._self, this._then);

  final ActivityProgressModel _self;
  final $Res Function(ActivityProgressModel) _then;

  /// Create a copy of ActivityProgressModel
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

/// Adds pattern-matching-related methods to [ActivityProgressModel].
extension ActivityProgressModelPatterns on ActivityProgressModel {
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
    TResult Function(_ActivityProgressModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActivityProgressModel() when $default != null:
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
    TResult Function(_ActivityProgressModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityProgressModel():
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
    TResult? Function(_ActivityProgressModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActivityProgressModel() when $default != null:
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
      case _ActivityProgressModel() when $default != null:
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
      case _ActivityProgressModel():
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
      case _ActivityProgressModel() when $default != null:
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
@JsonSerializable()
class _ActivityProgressModel implements ActivityProgressModel {
  const _ActivityProgressModel(
      {required this.activityId,
      required this.userId,
      required this.currentStep,
      required final Map<String, dynamic> completedSteps,
      required this.startedAt,
      required this.lastUpdatedAt,
      required this.abandoned})
      : _completedSteps = completedSteps;
  factory _ActivityProgressModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityProgressModelFromJson(json);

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

  @override
  final DateTime startedAt;
  @override
  final DateTime? lastUpdatedAt;
  @override
  final bool abandoned;

  /// Create a copy of ActivityProgressModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ActivityProgressModelCopyWith<_ActivityProgressModel> get copyWith =>
      __$ActivityProgressModelCopyWithImpl<_ActivityProgressModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ActivityProgressModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ActivityProgressModel &&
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

  @JsonKey(includeFromJson: false, includeToJson: false)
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
    return 'ActivityProgressModel(activityId: $activityId, userId: $userId, currentStep: $currentStep, completedSteps: $completedSteps, startedAt: $startedAt, lastUpdatedAt: $lastUpdatedAt, abandoned: $abandoned)';
  }
}

/// @nodoc
abstract mixin class _$ActivityProgressModelCopyWith<$Res>
    implements $ActivityProgressModelCopyWith<$Res> {
  factory _$ActivityProgressModelCopyWith(_ActivityProgressModel value,
          $Res Function(_ActivityProgressModel) _then) =
      __$ActivityProgressModelCopyWithImpl;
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
class __$ActivityProgressModelCopyWithImpl<$Res>
    implements _$ActivityProgressModelCopyWith<$Res> {
  __$ActivityProgressModelCopyWithImpl(this._self, this._then);

  final _ActivityProgressModel _self;
  final $Res Function(_ActivityProgressModel) _then;

  /// Create a copy of ActivityProgressModel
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
    return _then(_ActivityProgressModel(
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
