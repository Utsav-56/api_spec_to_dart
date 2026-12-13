import 'exports.dart';
part 'postman_url_object_value.freezed.dart';
part 'postman_url_object_value.g.dart';

@freezed
@jsonSerializable
class PostmanUrlObjectValue with _$PostmanUrlObjectValue {
  const PostmanUrlObjectValue({
    this.raw,
    this.protocol,
    this.host,
    this.path,
    this.port,
    this.query,
    this.hash,
    this.variable,
  });

  factory PostmanUrlObjectValue.fromJson(Map<String, dynamic> json) =>
      _$PostmanUrlObjectValueFromJson(json);

  /// raw
  @JsonKey(name: PostmanUrlObjectValue.rawKey_)
  final String? raw;

  /// protocol
  @JsonKey(name: PostmanUrlObjectValue.protocolKey_)
  final String? protocol;

  /// host
  @JsonKey(name: PostmanUrlObjectValue.hostKey_)
  final PostmanHost? host;

  /// path
  @JsonKey(name: PostmanUrlObjectValue.pathKey_)
  final PostmanUrlObjectValuePath? path;

  /// port
  @JsonKey(name: PostmanUrlObjectValue.portKey_)
  final String? port;

  /// query
  @JsonKey(name: PostmanUrlObjectValue.queryKey_)
  final List<PostmanQueryParam>? query;

  /// hash
  @JsonKey(name: PostmanUrlObjectValue.hashKey_)
  final String? hash;

  /// variable
  @JsonKey(name: PostmanUrlObjectValue.variableKey_)
  final List<PostmanVariable>? variable;

  static const String rawKey_ = 'raw';

  static const String protocolKey_ = 'protocol';

  static const String hostKey_ = 'host';

  static const String pathKey_ = 'path';

  static const String portKey_ = 'port';

  static const String queryKey_ = 'query';

  static const String hashKey_ = 'hash';

  static const String variableKey_ = 'variable';

  Map<String, dynamic> toJson() => _$PostmanUrlObjectValueToJson(this);
}

const _postmanUrlObjectValueSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanUrlObjectValue',
  'type': 'object',
  'properties': {
    'raw': {
      'type': ['string', 'null'],
    },
    'protocol': {
      'type': ['string', 'null'],
    },
    'host': {
      'anyOf': [
        {
          'oneOf': [
            {'type': 'string'},
            {
              'type': 'array',
              'items': {'type': 'string'},
            },
          ],
        },
        {'type': 'null'},
      ],
    },
    'path': {
      'anyOf': [
        {
          'oneOf': [
            {'type': 'string'},
            {
              'type': 'array',
              'items': {
                'oneOf': [
                  {'type': 'string'},
                  {
                    'type': 'object',
                    'properties': {
                      'type': {
                        'type': ['string', 'null'],
                      },
                      'value': {
                        'type': ['string', 'null'],
                      },
                    },
                  },
                ],
              },
            },
          ],
        },
        {'type': 'null'},
      ],
    },
    'port': {
      'type': ['string', 'null'],
    },
    'query': {
      'type': ['array', 'null'],
      'items': {
        'type': 'object',
        'properties': {
          'key': {
            'type': ['string', 'null'],
          },
          'value': {
            'type': ['string', 'null'],
          },
          'disabled': {
            'type': ['boolean', 'null'],
            'default': false,
          },
          'description': {
            'oneOf': [
              {
                'type': 'object',
                'properties': {
                  'content': {
                    'type': ['string', 'null'],
                  },
                  'type': {
                    'type': ['string', 'null'],
                  },
                  'version': <String, dynamic>{},
                },
              },
              {'type': 'string'},
              {'type': 'null'},
            ],
          },
        },
      },
    },
    'hash': {
      'type': ['string', 'null'],
    },
    'variable': {
      'type': ['array', 'null'],
      'items': {
        'type': 'object',
        'properties': {
          'id': {
            'type': ['string', 'null'],
          },
          'key': {
            'type': ['string', 'null'],
          },
          'value': <String, dynamic>{},
          'type': {
            'type': ['string', 'null'],
            'enum': ['string', 'boolean', 'any', 'number', null],
          },
          'name': {
            'type': ['string', 'null'],
          },
          'description': {
            'oneOf': [
              {
                'type': 'object',
                'properties': {
                  'content': {
                    'type': ['string', 'null'],
                  },
                  'type': {
                    'type': ['string', 'null'],
                  },
                  'version': <String, dynamic>{},
                },
              },
              {'type': 'string'},
              {'type': 'null'},
            ],
          },
          'system': {
            'type': ['boolean', 'null'],
            'default': false,
          },
          'disabled': {
            'type': ['boolean', 'null'],
            'default': false,
          },
        },
        'anyOf': [
          {
            'required': ['id'],
          },
          {
            'required': ['key'],
          },
          {
            'required': ['id', 'key'],
          },
        ],
      },
    },
  },
};

final class PostmanUrlObjectValueValidator extends JsonValidator {
  PostmanUrlObjectValueValidator._();

  static final instance = PostmanUrlObjectValueValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanUrlObjectValueSchema;
}

extension PostmanUrlObjectValueValidation on PostmanUrlObjectValue {
  List<ValidationError>? validate() {
    final result = PostmanUrlObjectValueValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
