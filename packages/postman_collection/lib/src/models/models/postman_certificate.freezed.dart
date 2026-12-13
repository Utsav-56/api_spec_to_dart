// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'postman_certificate.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostmanCertificate {
  /// Create a copy of PostmanCertificate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PostmanCertificateCopyWith<PostmanCertificate> get copyWith =>
      _$PostmanCertificateCopyWithImpl<PostmanCertificate>(
        this as PostmanCertificate,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as PostmanCertificate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PostmanCertificate &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            const DeepCollectionEquality().equals(
              other.matches,
              _this.matches,
            ) &&
            (identical(other.key, _this.key) || other.key == _this.key) &&
            (identical(other.cert, _this.cert) || other.cert == _this.cert) &&
            (identical(other.passphrase, _this.passphrase) ||
                other.passphrase == _this.passphrase));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    final _this = this as PostmanCertificate;
    return Object.hash(
      runtimeType,
      _this.name,
      const DeepCollectionEquality().hash(_this.matches),
      _this.key,
      _this.cert,
      _this.passphrase,
    );
  }

  @override
  String toString() {
    final _this = this as PostmanCertificate;
    return 'PostmanCertificate(name: ${_this.name}, matches: ${_this.matches}, key: ${_this.key}, cert: ${_this.cert}, passphrase: ${_this.passphrase})';
  }
}

/// @nodoc
abstract mixin class $PostmanCertificateCopyWith<$Res> {
  factory $PostmanCertificateCopyWith(
    PostmanCertificate value,
    $Res Function(PostmanCertificate) _then,
  ) = _$PostmanCertificateCopyWithImpl;
  @useResult
  $Res call({
    String? name,
    List<String>? matches,
    PostmanCertificateKey? key,
    PostmanCertificateCert? cert,
    String? passphrase,
  });

  $PostmanCertificateKeyCopyWith<$Res>? get key;
  $PostmanCertificateCertCopyWith<$Res>? get cert;
}

/// @nodoc
class _$PostmanCertificateCopyWithImpl<$Res>
    implements $PostmanCertificateCopyWith<$Res> {
  _$PostmanCertificateCopyWithImpl(this._self, this._then);

  final PostmanCertificate _self;
  final $Res Function(PostmanCertificate) _then;

  /// Create a copy of PostmanCertificate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? matches = freezed,
    Object? key = freezed,
    Object? cert = freezed,
    Object? passphrase = freezed,
  }) {
    return _then(
      PostmanCertificate(
        name: freezed == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        matches: freezed == matches
            ? _self.matches
            : matches // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        key: freezed == key
            ? _self.key
            : key // ignore: cast_nullable_to_non_nullable
                  as PostmanCertificateKey?,
        cert: freezed == cert
            ? _self.cert
            : cert // ignore: cast_nullable_to_non_nullable
                  as PostmanCertificateCert?,
        passphrase: freezed == passphrase
            ? _self.passphrase
            : passphrase // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of PostmanCertificate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PostmanCertificateKeyCopyWith<$Res>? get key {
    if (_self.key == null) {
      return null;
    }

    return $PostmanCertificateKeyCopyWith<$Res>(_self.key!, (value) {
      return _then(_self.copyWith(key: value));
    });
  }

  /// Create a copy of PostmanCertificate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PostmanCertificateCertCopyWith<$Res>? get cert {
    if (_self.cert == null) {
      return null;
    }

    return $PostmanCertificateCertCopyWith<$Res>(_self.cert!, (value) {
      return _then(_self.copyWith(cert: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PostmanCertificate].
extension PostmanCertificatePatterns on PostmanCertificate {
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
