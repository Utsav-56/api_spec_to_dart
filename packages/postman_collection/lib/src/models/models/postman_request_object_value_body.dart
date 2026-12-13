import 'exports.dart';
part 'postman_request_object_value_body.freezed.dart';
part 'postman_request_object_value_body.g.dart';

@freezed
@jsonSerializable
class PostmanRequestObjectValueBody with _$PostmanRequestObjectValueBody {
  const PostmanRequestObjectValueBody({
    this.mode,
    this.raw,
    this.graphql,
    this.urlencoded,
    this.formdata,
    this.file,
    this.options,
    this.disabled = false,
  });

  factory PostmanRequestObjectValueBody.fromJson(Map<String, dynamic> json) =>
      _$PostmanRequestObjectValueBodyFromJson(json);

  /// mode
  @JsonKey(name: PostmanRequestObjectValueBody.modeKey_)
  final PostmanRequestObjectValueBodyMode? mode;

  /// raw
  @JsonKey(name: PostmanRequestObjectValueBody.rawKey_)
  final String? raw;

  /// graphql
  @JsonKey(name: PostmanRequestObjectValueBody.graphqlKey_)
  final Map<String, dynamic>? graphql;

  /// urlencoded
  @JsonKey(name: PostmanRequestObjectValueBody.urlencodedKey_)
  final List<PostmanUrlEncodedParameter>? urlencoded;

  /// formdata
  @JsonKey(name: PostmanRequestObjectValueBody.formdataKey_)
  final List<PostmanFormParameter>? formdata;

  /// file
  @JsonKey(name: PostmanRequestObjectValueBody.fileKey_)
  final PostmanRequestObjectValueBodyFile? file;

  /// options
  @JsonKey(name: PostmanRequestObjectValueBody.optionsKey_)
  final Map<String, dynamic>? options;

  /// disabled
  @JsonKey(name: PostmanRequestObjectValueBody.disabledKey_)
  final bool disabled;

  static const String modeKey_ = 'mode';

  static const String rawKey_ = 'raw';

  static const String graphqlKey_ = 'graphql';

  static const String urlencodedKey_ = 'urlencoded';

  static const String formdataKey_ = 'formdata';

  static const String fileKey_ = 'file';

  static const String optionsKey_ = 'options';

  static const String disabledKey_ = 'disabled';

  Map<String, dynamic> toJson() => _$PostmanRequestObjectValueBodyToJson(this);
}

const _postmanRequestObjectValueBodySchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanRequestObjectValueBody',
  'type': 'object',
  'properties': {
    'mode': {
      'enum': ['raw', 'urlencoded', 'formdata', 'file', 'graphql', null],
    },
    'raw': {
      'type': ['string', 'null'],
    },
    'graphql': {
      'type': ['object', 'null'],
    },
    'urlencoded': {
      'type': ['array', 'null'],
      'items': {
        'type': 'object',
        'properties': {
          'key': {'type': 'string'},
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
        'required': ['key'],
      },
    },
    'formdata': {
      'type': ['array', 'null'],
      'items': {
        'type': 'object',
        'anyOf': [
          {
            'properties': {
              'key': {'type': 'string'},
              'value': {
                'type': ['string', 'null'],
              },
              'disabled': {
                'type': ['boolean', 'null'],
                'default': false,
              },
              'type': {
                'type': ['string', 'null'],
                'enum': ['text', null],
              },
              'contentType': {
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
            },
            'required': ['key'],
          },
          {
            'properties': {
              'key': {'type': 'string'},
              'src': {
                'type': ['array', 'string', 'null'],
              },
              'disabled': {
                'type': ['boolean', 'null'],
                'default': false,
              },
              'type': {
                'type': ['string', 'null'],
                'enum': ['file', null],
              },
              'contentType': {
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
            },
            'required': ['key'],
          },
        ],
      },
    },
    'file': {
      'type': ['object', 'null'],
      'properties': {
        'src': {
          'oneOf': [
            {'type': 'string'},
            {'type': 'null'},
          ],
        },
        'content': {
          'type': ['string', 'null'],
        },
      },
    },
    'options': {
      'type': ['object', 'null'],
    },
    'disabled': {
      'type': ['boolean', 'null'],
      'default': false,
    },
  },
};

final class PostmanRequestObjectValueBodyValidator extends JsonValidator {
  PostmanRequestObjectValueBodyValidator._();

  static final instance = PostmanRequestObjectValueBodyValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanRequestObjectValueBodySchema;
}

extension PostmanRequestObjectValueBodyValidation
    on PostmanRequestObjectValueBody {
  List<ValidationError>? validate() {
    final result = PostmanRequestObjectValueBodyValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
