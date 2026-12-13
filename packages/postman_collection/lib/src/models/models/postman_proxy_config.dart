import 'exports.dart';
part 'postman_proxy_config.freezed.dart';
part 'postman_proxy_config.g.dart';

@freezed
@jsonSerializable
class PostmanProxyConfig with _$PostmanProxyConfig {
  const PostmanProxyConfig({
    this.match = 'http+https://*/*',
    this.host,
    this.port = 8080,
    this.tunnel = false,
    this.disabled = false,
  });

  factory PostmanProxyConfig.fromJson(Map<String, dynamic> json) =>
      _$PostmanProxyConfigFromJson(json);

  /// match
  @JsonKey(name: PostmanProxyConfig.matchKey_)
  final String match;

  /// host
  @JsonKey(name: PostmanProxyConfig.hostKey_)
  final String? host;

  /// port
  @JsonKey(name: PostmanProxyConfig.portKey_)
  final int port;

  /// tunnel
  @JsonKey(name: PostmanProxyConfig.tunnelKey_)
  final bool tunnel;

  /// disabled
  @JsonKey(name: PostmanProxyConfig.disabledKey_)
  final bool disabled;

  static const String matchKey_ = 'match';

  static const String hostKey_ = 'host';

  static const String portKey_ = 'port';

  static const String tunnelKey_ = 'tunnel';

  static const String disabledKey_ = 'disabled';

  Map<String, dynamic> toJson() => _$PostmanProxyConfigToJson(this);
}

const _postmanProxyConfigSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanProxyConfig',
  'type': 'object',
  'properties': {
    'match': {
      'default': 'http+https://*/*',
      'type': ['string', 'null'],
    },
    'host': {
      'type': ['string', 'null'],
    },
    'port': {
      'type': ['integer', 'null'],
      'minimum': 0,
      'default': 8080,
    },
    'tunnel': {
      'default': false,
      'type': ['boolean', 'null'],
    },
    'disabled': {
      'type': ['boolean', 'null'],
      'default': false,
    },
  },
};

final class PostmanProxyConfigValidator extends JsonValidator {
  PostmanProxyConfigValidator._();

  static final instance = PostmanProxyConfigValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanProxyConfigSchema;
}

extension PostmanProxyConfigValidation on PostmanProxyConfig {
  List<ValidationError>? validate() {
    final result = PostmanProxyConfigValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
