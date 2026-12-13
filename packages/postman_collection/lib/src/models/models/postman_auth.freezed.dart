// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'postman_auth.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostmanAuth {
  /// Create a copy of PostmanAuth
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PostmanAuthCopyWith<PostmanAuth> get copyWith =>
      _$PostmanAuthCopyWithImpl<PostmanAuth>(this as PostmanAuth, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as PostmanAuth;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PostmanAuth &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            const DeepCollectionEquality().equals(other.noauth, _this.noauth) &&
            const DeepCollectionEquality().equals(other.apikey, _this.apikey) &&
            const DeepCollectionEquality().equals(other.awsv4, _this.awsv4) &&
            const DeepCollectionEquality().equals(other.basic, _this.basic) &&
            const DeepCollectionEquality().equals(other.bearer, _this.bearer) &&
            const DeepCollectionEquality().equals(other.digest, _this.digest) &&
            const DeepCollectionEquality().equals(
              other.edgegrid,
              _this.edgegrid,
            ) &&
            const DeepCollectionEquality().equals(other.hawk, _this.hawk) &&
            const DeepCollectionEquality().equals(other.ntlm, _this.ntlm) &&
            const DeepCollectionEquality().equals(other.oauth1, _this.oauth1) &&
            const DeepCollectionEquality().equals(other.oauth2, _this.oauth2));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PostmanAuth;
    return Object.hash(
      runtimeType,
      _this.type,
      const DeepCollectionEquality().hash(_this.noauth),
      const DeepCollectionEquality().hash(_this.apikey),
      const DeepCollectionEquality().hash(_this.awsv4),
      const DeepCollectionEquality().hash(_this.basic),
      const DeepCollectionEquality().hash(_this.bearer),
      const DeepCollectionEquality().hash(_this.digest),
      const DeepCollectionEquality().hash(_this.edgegrid),
      const DeepCollectionEquality().hash(_this.hawk),
      const DeepCollectionEquality().hash(_this.ntlm),
      const DeepCollectionEquality().hash(_this.oauth1),
      const DeepCollectionEquality().hash(_this.oauth2),
    );
  }

  @override
  String toString() {
    final _this = this as PostmanAuth;
    return 'PostmanAuth(type: ${_this.type}, noauth: ${_this.noauth}, apikey: ${_this.apikey}, awsv4: ${_this.awsv4}, basic: ${_this.basic}, bearer: ${_this.bearer}, digest: ${_this.digest}, edgegrid: ${_this.edgegrid}, hawk: ${_this.hawk}, ntlm: ${_this.ntlm}, oauth1: ${_this.oauth1}, oauth2: ${_this.oauth2})';
  }
}

/// @nodoc
abstract mixin class $PostmanAuthCopyWith<$Res> {
  factory $PostmanAuthCopyWith(
    PostmanAuth value,
    $Res Function(PostmanAuth) _then,
  ) = _$PostmanAuthCopyWithImpl;
  @useResult
  $Res call({
    PostmanAuthType type,
    dynamic noauth,
    List<PostmanAuthAttribute>? apikey,
    List<PostmanAuthAttribute>? awsv4,
    List<PostmanAuthAttribute>? basic,
    List<PostmanAuthAttribute>? bearer,
    List<PostmanAuthAttribute>? digest,
    List<PostmanAuthAttribute>? edgegrid,
    List<PostmanAuthAttribute>? hawk,
    List<PostmanAuthAttribute>? ntlm,
    List<PostmanAuthAttribute>? oauth1,
    List<PostmanAuthAttribute>? oauth2,
  });
}

/// @nodoc
class _$PostmanAuthCopyWithImpl<$Res> implements $PostmanAuthCopyWith<$Res> {
  _$PostmanAuthCopyWithImpl(this._self, this._then);

  final PostmanAuth _self;
  final $Res Function(PostmanAuth) _then;

  /// Create a copy of PostmanAuth
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? noauth = freezed,
    Object? apikey = freezed,
    Object? awsv4 = freezed,
    Object? basic = freezed,
    Object? bearer = freezed,
    Object? digest = freezed,
    Object? edgegrid = freezed,
    Object? hawk = freezed,
    Object? ntlm = freezed,
    Object? oauth1 = freezed,
    Object? oauth2 = freezed,
  }) {
    return _then(
      PostmanAuth(
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as PostmanAuthType,
        noauth: freezed == noauth
            ? _self.noauth
            : noauth // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        apikey: freezed == apikey
            ? _self.apikey
            : apikey // ignore: cast_nullable_to_non_nullable
                  as List<PostmanAuthAttribute>?,
        awsv4: freezed == awsv4
            ? _self.awsv4
            : awsv4 // ignore: cast_nullable_to_non_nullable
                  as List<PostmanAuthAttribute>?,
        basic: freezed == basic
            ? _self.basic
            : basic // ignore: cast_nullable_to_non_nullable
                  as List<PostmanAuthAttribute>?,
        bearer: freezed == bearer
            ? _self.bearer
            : bearer // ignore: cast_nullable_to_non_nullable
                  as List<PostmanAuthAttribute>?,
        digest: freezed == digest
            ? _self.digest
            : digest // ignore: cast_nullable_to_non_nullable
                  as List<PostmanAuthAttribute>?,
        edgegrid: freezed == edgegrid
            ? _self.edgegrid
            : edgegrid // ignore: cast_nullable_to_non_nullable
                  as List<PostmanAuthAttribute>?,
        hawk: freezed == hawk
            ? _self.hawk
            : hawk // ignore: cast_nullable_to_non_nullable
                  as List<PostmanAuthAttribute>?,
        ntlm: freezed == ntlm
            ? _self.ntlm
            : ntlm // ignore: cast_nullable_to_non_nullable
                  as List<PostmanAuthAttribute>?,
        oauth1: freezed == oauth1
            ? _self.oauth1
            : oauth1 // ignore: cast_nullable_to_non_nullable
                  as List<PostmanAuthAttribute>?,
        oauth2: freezed == oauth2
            ? _self.oauth2
            : oauth2 // ignore: cast_nullable_to_non_nullable
                  as List<PostmanAuthAttribute>?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PostmanAuth].
extension PostmanAuthPatterns on PostmanAuth {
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
