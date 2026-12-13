// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'postman_request_object_value_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostmanRequestObjectValueBody {
  /// Create a copy of PostmanRequestObjectValueBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PostmanRequestObjectValueBodyCopyWith<PostmanRequestObjectValueBody>
  get copyWith =>
      _$PostmanRequestObjectValueBodyCopyWithImpl<
        PostmanRequestObjectValueBody
      >(this as PostmanRequestObjectValueBody, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as PostmanRequestObjectValueBody;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PostmanRequestObjectValueBody &&
            (identical(other.mode, _this.mode) || other.mode == _this.mode) &&
            (identical(other.raw, _this.raw) || other.raw == _this.raw) &&
            const DeepCollectionEquality().equals(
              other.graphql,
              _this.graphql,
            ) &&
            const DeepCollectionEquality().equals(
              other.urlencoded,
              _this.urlencoded,
            ) &&
            const DeepCollectionEquality().equals(
              other.formdata,
              _this.formdata,
            ) &&
            (identical(other.file, _this.file) || other.file == _this.file) &&
            const DeepCollectionEquality().equals(
              other.options,
              _this.options,
            ) &&
            (identical(other.disabled, _this.disabled) ||
                other.disabled == _this.disabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PostmanRequestObjectValueBody;
    return Object.hash(
      runtimeType,
      _this.mode,
      _this.raw,
      const DeepCollectionEquality().hash(_this.graphql),
      const DeepCollectionEquality().hash(_this.urlencoded),
      const DeepCollectionEquality().hash(_this.formdata),
      _this.file,
      const DeepCollectionEquality().hash(_this.options),
      _this.disabled,
    );
  }

  @override
  String toString() {
    final _this = this as PostmanRequestObjectValueBody;
    return 'PostmanRequestObjectValueBody(mode: ${_this.mode}, raw: ${_this.raw}, graphql: ${_this.graphql}, urlencoded: ${_this.urlencoded}, formdata: ${_this.formdata}, file: ${_this.file}, options: ${_this.options}, disabled: ${_this.disabled})';
  }
}

/// @nodoc
abstract mixin class $PostmanRequestObjectValueBodyCopyWith<$Res> {
  factory $PostmanRequestObjectValueBodyCopyWith(
    PostmanRequestObjectValueBody value,
    $Res Function(PostmanRequestObjectValueBody) _then,
  ) = _$PostmanRequestObjectValueBodyCopyWithImpl;
  @useResult
  $Res call({
    PostmanRequestObjectValueBodyMode? mode,
    String? raw,
    Map<String, dynamic>? graphql,
    List<PostmanUrlEncodedParameter>? urlencoded,
    List<PostmanFormParameter>? formdata,
    PostmanRequestObjectValueBodyFile? file,
    Map<String, dynamic>? options,
    bool disabled,
  });

  $PostmanRequestObjectValueBodyFileCopyWith<$Res>? get file;
}

/// @nodoc
class _$PostmanRequestObjectValueBodyCopyWithImpl<$Res>
    implements $PostmanRequestObjectValueBodyCopyWith<$Res> {
  _$PostmanRequestObjectValueBodyCopyWithImpl(this._self, this._then);

  final PostmanRequestObjectValueBody _self;
  final $Res Function(PostmanRequestObjectValueBody) _then;

  /// Create a copy of PostmanRequestObjectValueBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mode = freezed,
    Object? raw = freezed,
    Object? graphql = freezed,
    Object? urlencoded = freezed,
    Object? formdata = freezed,
    Object? file = freezed,
    Object? options = freezed,
    Object? disabled = null,
  }) {
    return _then(
      PostmanRequestObjectValueBody(
        mode: freezed == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as PostmanRequestObjectValueBodyMode?,
        raw: freezed == raw
            ? _self.raw
            : raw // ignore: cast_nullable_to_non_nullable
                  as String?,
        graphql: freezed == graphql
            ? _self.graphql
            : graphql // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        urlencoded: freezed == urlencoded
            ? _self.urlencoded
            : urlencoded // ignore: cast_nullable_to_non_nullable
                  as List<PostmanUrlEncodedParameter>?,
        formdata: freezed == formdata
            ? _self.formdata
            : formdata // ignore: cast_nullable_to_non_nullable
                  as List<PostmanFormParameter>?,
        file: freezed == file
            ? _self.file
            : file // ignore: cast_nullable_to_non_nullable
                  as PostmanRequestObjectValueBodyFile?,
        options: freezed == options
            ? _self.options
            : options // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        disabled: null == disabled
            ? _self.disabled
            : disabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of PostmanRequestObjectValueBody
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PostmanRequestObjectValueBodyFileCopyWith<$Res>? get file {
    if (_self.file == null) {
      return null;
    }

    return $PostmanRequestObjectValueBodyFileCopyWith<$Res>(_self.file!, (
      value,
    ) {
      return _then(_self.copyWith(file: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PostmanRequestObjectValueBody].
extension PostmanRequestObjectValueBodyPatterns
    on PostmanRequestObjectValueBody {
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
