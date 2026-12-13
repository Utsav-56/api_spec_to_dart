// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'postman_collection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostmanCollection {
  /// Create a copy of PostmanCollection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PostmanCollectionCopyWith<PostmanCollection> get copyWith =>
      _$PostmanCollectionCopyWithImpl<PostmanCollection>(
        this as PostmanCollection,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as PostmanCollection;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PostmanCollection &&
            (identical(other.info, _this.info) || other.info == _this.info) &&
            const DeepCollectionEquality().equals(other.item, _this.item) &&
            const DeepCollectionEquality().equals(other.event, _this.event) &&
            const DeepCollectionEquality().equals(
              other.variable,
              _this.variable,
            ) &&
            (identical(other.auth, _this.auth) || other.auth == _this.auth) &&
            const DeepCollectionEquality().equals(
              other.protocolProfileBehavior,
              _this.protocolProfileBehavior,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PostmanCollection;
    return Object.hash(
      runtimeType,
      _this.info,
      const DeepCollectionEquality().hash(_this.item),
      const DeepCollectionEquality().hash(_this.event),
      const DeepCollectionEquality().hash(_this.variable),
      _this.auth,
      const DeepCollectionEquality().hash(_this.protocolProfileBehavior),
    );
  }

  @override
  String toString() {
    final _this = this as PostmanCollection;
    return 'PostmanCollection(info: ${_this.info}, item: ${_this.item}, event: ${_this.event}, variable: ${_this.variable}, auth: ${_this.auth}, protocolProfileBehavior: ${_this.protocolProfileBehavior})';
  }
}

/// @nodoc
abstract mixin class $PostmanCollectionCopyWith<$Res> {
  factory $PostmanCollectionCopyWith(
    PostmanCollection value,
    $Res Function(PostmanCollection) _then,
  ) = _$PostmanCollectionCopyWithImpl;
  @useResult
  $Res call({
    PostmanInfo info,
    List<PostmanItems> item,
    PostmanEventList? event,
    PostmanVariableList? variable,
    PostmanAuth? auth,
    PostmanProtocolProfileBehavior? protocolProfileBehavior,
  });

  $PostmanInfoCopyWith<$Res> get info;
  $PostmanAuthCopyWith<$Res>? get auth;
}

/// @nodoc
class _$PostmanCollectionCopyWithImpl<$Res>
    implements $PostmanCollectionCopyWith<$Res> {
  _$PostmanCollectionCopyWithImpl(this._self, this._then);

  final PostmanCollection _self;
  final $Res Function(PostmanCollection) _then;

  /// Create a copy of PostmanCollection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? info = null,
    Object? item = null,
    Object? event = freezed,
    Object? variable = freezed,
    Object? auth = freezed,
    Object? protocolProfileBehavior = freezed,
  }) {
    return _then(
      PostmanCollection(
        info: null == info
            ? _self.info
            : info // ignore: cast_nullable_to_non_nullable
                  as PostmanInfo,
        item: null == item
            ? _self.item
            : item // ignore: cast_nullable_to_non_nullable
                  as List<PostmanItems>,
        event: freezed == event
            ? _self.event
            : event // ignore: cast_nullable_to_non_nullable
                  as PostmanEventList?,
        variable: freezed == variable
            ? _self.variable
            : variable // ignore: cast_nullable_to_non_nullable
                  as PostmanVariableList?,
        auth: freezed == auth
            ? _self.auth
            : auth // ignore: cast_nullable_to_non_nullable
                  as PostmanAuth?,
        protocolProfileBehavior: freezed == protocolProfileBehavior
            ? _self.protocolProfileBehavior
            : protocolProfileBehavior // ignore: cast_nullable_to_non_nullable
                  as PostmanProtocolProfileBehavior?,
      ),
    );
  }

  /// Create a copy of PostmanCollection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PostmanInfoCopyWith<$Res> get info {
    return $PostmanInfoCopyWith<$Res>(_self.info, (value) {
      return _then(_self.copyWith(info: value));
    });
  }

  /// Create a copy of PostmanCollection
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PostmanAuthCopyWith<$Res>? get auth {
    if (_self.auth == null) {
      return null;
    }

    return $PostmanAuthCopyWith<$Res>(_self.auth!, (value) {
      return _then(_self.copyWith(auth: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PostmanCollection].
extension PostmanCollectionPatterns on PostmanCollection {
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
