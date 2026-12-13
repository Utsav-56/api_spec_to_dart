// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'postman_cookie.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostmanCookie {
  /// Create a copy of PostmanCookie
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PostmanCookieCopyWith<PostmanCookie> get copyWith =>
      _$PostmanCookieCopyWithImpl<PostmanCookie>(
        this as PostmanCookie,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as PostmanCookie;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PostmanCookie &&
            (identical(other.domain, _this.domain) ||
                other.domain == _this.domain) &&
            (identical(other.expires, _this.expires) ||
                other.expires == _this.expires) &&
            (identical(other.maxAge, _this.maxAge) ||
                other.maxAge == _this.maxAge) &&
            (identical(other.hostOnly, _this.hostOnly) ||
                other.hostOnly == _this.hostOnly) &&
            (identical(other.httpOnly, _this.httpOnly) ||
                other.httpOnly == _this.httpOnly) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.path, _this.path) || other.path == _this.path) &&
            (identical(other.secure, _this.secure) ||
                other.secure == _this.secure) &&
            (identical(other.session, _this.session) ||
                other.session == _this.session) &&
            (identical(other.value, _this.value) ||
                other.value == _this.value) &&
            const DeepCollectionEquality().equals(
              other.extensions,
              _this.extensions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PostmanCookie;
    return Object.hash(
      runtimeType,
      _this.domain,
      _this.expires,
      _this.maxAge,
      _this.hostOnly,
      _this.httpOnly,
      _this.name,
      _this.path,
      _this.secure,
      _this.session,
      _this.value,
      const DeepCollectionEquality().hash(_this.extensions),
    );
  }

  @override
  String toString() {
    final _this = this as PostmanCookie;
    return 'PostmanCookie(domain: ${_this.domain}, expires: ${_this.expires}, maxAge: ${_this.maxAge}, hostOnly: ${_this.hostOnly}, httpOnly: ${_this.httpOnly}, name: ${_this.name}, path: ${_this.path}, secure: ${_this.secure}, session: ${_this.session}, value: ${_this.value}, extensions: ${_this.extensions})';
  }
}

/// @nodoc
abstract mixin class $PostmanCookieCopyWith<$Res> {
  factory $PostmanCookieCopyWith(
    PostmanCookie value,
    $Res Function(PostmanCookie) _then,
  ) = _$PostmanCookieCopyWithImpl;
  @useResult
  $Res call({
    String domain,
    String? expires,
    String? maxAge,
    bool? hostOnly,
    bool? httpOnly,
    String? name,
    String path,
    bool? secure,
    bool? session,
    String? value,
    List<dynamic>? extensions,
  });
}

/// @nodoc
class _$PostmanCookieCopyWithImpl<$Res>
    implements $PostmanCookieCopyWith<$Res> {
  _$PostmanCookieCopyWithImpl(this._self, this._then);

  final PostmanCookie _self;
  final $Res Function(PostmanCookie) _then;

  /// Create a copy of PostmanCookie
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? domain = null,
    Object? expires = freezed,
    Object? maxAge = freezed,
    Object? hostOnly = freezed,
    Object? httpOnly = freezed,
    Object? name = freezed,
    Object? path = null,
    Object? secure = freezed,
    Object? session = freezed,
    Object? value = freezed,
    Object? extensions = freezed,
  }) {
    return _then(
      PostmanCookie(
        domain: null == domain
            ? _self.domain
            : domain // ignore: cast_nullable_to_non_nullable
                  as String,
        expires: freezed == expires
            ? _self.expires
            : expires // ignore: cast_nullable_to_non_nullable
                  as String?,
        maxAge: freezed == maxAge
            ? _self.maxAge
            : maxAge // ignore: cast_nullable_to_non_nullable
                  as String?,
        hostOnly: freezed == hostOnly
            ? _self.hostOnly
            : hostOnly // ignore: cast_nullable_to_non_nullable
                  as bool?,
        httpOnly: freezed == httpOnly
            ? _self.httpOnly
            : httpOnly // ignore: cast_nullable_to_non_nullable
                  as bool?,
        name: freezed == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        path: null == path
            ? _self.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String,
        secure: freezed == secure
            ? _self.secure
            : secure // ignore: cast_nullable_to_non_nullable
                  as bool?,
        session: freezed == session
            ? _self.session
            : session // ignore: cast_nullable_to_non_nullable
                  as bool?,
        value: freezed == value
            ? _self.value
            : value // ignore: cast_nullable_to_non_nullable
                  as String?,
        extensions: freezed == extensions
            ? _self.extensions
            : extensions // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>?,
      ),
    );
  }
}

/// Adds pattern-matching-related methods to [PostmanCookie].
extension PostmanCookiePatterns on PostmanCookie {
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
