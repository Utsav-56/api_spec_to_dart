import 'exports.dart';
part 'postman_script.freezed.dart';
part 'postman_script.g.dart';

@freezed
@jsonSerializable
class PostmanScript with _$PostmanScript {
  const PostmanScript({this.id, this.type, this.exec, this.src, this.name});

  factory PostmanScript.fromJson(Map<String, dynamic> json) =>
      _$PostmanScriptFromJson(json);

  /// id
  @JsonKey(name: PostmanScript.idKey_)
  final String? id;

  /// type
  @JsonKey(name: PostmanScript.typeKey_)
  final String? type;

  /// exec
  @JsonKey(name: PostmanScript.execKey_)
  final PostmanScriptExec? exec;

  /// src
  @JsonKey(name: PostmanScript.srcKey_)
  final PostmanUrl? src;

  /// name
  @JsonKey(name: PostmanScript.nameKey_)
  final String? name;

  static const String idKey_ = 'id';

  static const String typeKey_ = 'type';

  static const String execKey_ = 'exec';

  static const String srcKey_ = 'src';

  static const String nameKey_ = 'name';

  Map<String, dynamic> toJson() => _$PostmanScriptToJson(this);
}

const _postmanScriptSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanScript',
  'type': 'object',
  'properties': {
    'id': {
      'type': ['string', 'null'],
    },
    'type': {
      'type': ['string', 'null'],
    },
    'exec': {
      'anyOf': [
        {
          'oneOf': [
            {
              'type': 'array',
              'items': {'type': 'string'},
            },
            {'type': 'string'},
          ],
        },
        {'type': 'null'},
      ],
    },
    'src': {
      'anyOf': [
        {
          'oneOf': [
            {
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
            },
            {'type': 'string'},
          ],
        },
        {'type': 'null'},
      ],
    },
    'name': {
      'type': ['string', 'null'],
    },
  },
};

final class PostmanScriptValidator extends JsonValidator {
  PostmanScriptValidator._();

  static final instance = PostmanScriptValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanScriptSchema;
}

extension PostmanScriptValidation on PostmanScript {
  List<ValidationError>? validate() {
    final result = PostmanScriptValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
