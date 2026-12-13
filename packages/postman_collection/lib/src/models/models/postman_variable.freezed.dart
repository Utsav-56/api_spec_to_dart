// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'postman_variable.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostmanVariable {
  /// Create a copy of PostmanVariable
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PostmanVariableCopyWith<PostmanVariable> get copyWith =>
      _$PostmanVariableCopyWithImpl<PostmanVariable>(
        this as PostmanVariable,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as PostmanVariable;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PostmanVariable &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.key, _this.key) || other.key == _this.key) &&
            const DeepCollectionEquality().equals(other.value, _this.value) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.description, _this.description) ||
                other.description == _this.description) &&
            (identical(other.system, _this.system) ||
                other.system == _this.system) &&
            (identical(other.disabled, _this.disabled) ||
                other.disabled == _this.disabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PostmanVariable;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.key,
      const DeepCollectionEquality().hash(_this.value),
      _this.type,
      _this.name,
      _this.description,
      _this.system,
      _this.disabled,
    );
  }

  @override
  String toString() {
    final _this = this as PostmanVariable;
    return 'PostmanVariable(id: ${_this.id}, key: ${_this.key}, value: ${_this.value}, type: ${_this.type}, name: ${_this.name}, description: ${_this.description}, system: ${_this.system}, disabled: ${_this.disabled})';
  }
}

/// @nodoc
abstract mixin class $PostmanVariableCopyWith<$Res> {
  factory $PostmanVariableCopyWith(
    PostmanVariable value,
    $Res Function(PostmanVariable) _then,
  ) = _$PostmanVariableCopyWithImpl;
  @useResult
  $Res call({
    String? id,
    String? key,
    dynamic value,
    PostmanVariableType? type,
    String? name,
    PostmanDescription? description,
    bool system,
    bool disabled,
  });
}

/// @nodoc
class _$PostmanVariableCopyWithImpl<$Res>
    implements $PostmanVariableCopyWith<$Res> {
  _$PostmanVariableCopyWithImpl(this._self, this._then);

  final PostmanVariable _self;
  final $Res Function(PostmanVariable) _then;

  /// Create a copy of PostmanVariable
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? key = freezed,
    Object? value = freezed,
    Object? type = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? system = null,
    Object? disabled = null,
  }) {
    return _then(
      PostmanVariable(
        id: freezed == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        key: freezed == key
            ? _self.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String?,
        value: freezed == value
            ? _self.value
            : value // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        type: freezed == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as PostmanVariableType?,
        name: freezed == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _self.description
            : description // ignore: cast_nullable_to_non_nullable
                  as PostmanDescription?,
        system: null == system
            ? _self.system
            : system // ignore: cast_nullable_to_non_nullable
                  as bool,
        disabled: null == disabled
            ? _self.disabled
            : disabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PostmanVariable].
extension PostmanVariablePatterns on PostmanVariable {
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
  TResult maybeMap<TResult extends Object?>({required TResult orElse()}) {
    final _that = this;
    switch (_that) {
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
  TResult map<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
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
  TResult? mapOrNull<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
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
  TResult maybeWhen<TResult extends Object?>({required TResult orElse()}) {
    final _that = this;
    switch (_that) {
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
  TResult when<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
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
  TResult? whenOrNull<TResult extends Object?>() {
    final _that = this;
    switch (_that) {
      case _:
        return null;
    }
  }
}
