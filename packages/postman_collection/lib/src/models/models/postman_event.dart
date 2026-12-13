import 'exports.dart';
part 'postman_event.freezed.dart';
part 'postman_event.g.dart';

@freezed
@jsonSerializable
class PostmanEvent with _$PostmanEvent {
  const PostmanEvent({
    this.id,
    required this.listen,
    this.script,
    this.disabled = false,
  });

  factory PostmanEvent.fromJson(Map<String, dynamic> json) =>
      _$PostmanEventFromJson(json);

  /// id
  @JsonKey(name: PostmanEvent.idKey_)
  final String? id;

  /// listen
  @JsonKey(name: PostmanEvent.listenKey_)
  final String listen;

  /// script
  @JsonKey(name: PostmanEvent.scriptKey_)
  final PostmanScript? script;

  /// disabled
  @JsonKey(name: PostmanEvent.disabledKey_)
  final bool disabled;

  static const String idKey_ = 'id';

  static const String listenKey_ = 'listen';

  static const String scriptKey_ = 'script';

  static const String disabledKey_ = 'disabled';

  Map<String, dynamic> toJson() => _$PostmanEventToJson(this);
}

const _postmanEventSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanEvent',
  'type': 'object',
  'properties': {
    'id': {
      'type': ['string', 'null'],
    },
    'listen': {'type': 'string'},
    'script': {
      'type': ['object', 'null'],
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
                            'enum': [
                              'string',
                              'boolean',
                              'any',
                              'number',
                              null,
                            ],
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
    },
    'disabled': {
      'type': ['boolean', 'null'],
      'default': false,
    },
  },
  'required': ['listen'],
};

final class PostmanEventValidator extends JsonValidator {
  PostmanEventValidator._();

  static final instance = PostmanEventValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanEventSchema;
}

extension PostmanEventValidation on PostmanEvent {
  List<ValidationError>? validate() {
    final result = PostmanEventValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
