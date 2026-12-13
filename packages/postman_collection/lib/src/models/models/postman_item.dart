import 'exports.dart';
part 'postman_item.freezed.dart';
part 'postman_item.g.dart';

@freezed
@jsonSerializable
class PostmanItem with _$PostmanItem {
  const PostmanItem({
    this.id,
    this.name,
    this.description,
    this.variable,
    this.event,
    required this.request,
    this.response,
    this.protocolProfileBehavior,
  });

  factory PostmanItem.fromJson(Map<String, dynamic> json) =>
      _$PostmanItemFromJson(json);

  /// id
  @JsonKey(name: PostmanItem.idKey_)
  final String? id;

  /// name
  @JsonKey(name: PostmanItem.nameKey_)
  final String? name;

  /// description
  @JsonKey(name: PostmanItem.descriptionKey_)
  final PostmanDescription? description;

  /// variable
  @JsonKey(name: PostmanItem.variableKey_)
  final PostmanVariableList? variable;

  /// event
  @JsonKey(name: PostmanItem.eventKey_)
  final PostmanEventList? event;

  /// request
  @JsonKey(name: PostmanItem.requestKey_)
  final PostmanRequest request;

  /// response
  @JsonKey(name: PostmanItem.responseKey_)
  final List<PostmanResponse>? response;

  /// protocolProfileBehavior
  @JsonKey(name: PostmanItem.protocolProfileBehaviorKey_)
  final PostmanProtocolProfileBehavior? protocolProfileBehavior;

  static const String idKey_ = 'id';

  static const String nameKey_ = 'name';

  static const String descriptionKey_ = 'description';

  static const String variableKey_ = 'variable';

  static const String eventKey_ = 'event';

  static const String requestKey_ = 'request';

  static const String responseKey_ = 'response';

  static const String protocolProfileBehaviorKey_ = 'protocolProfileBehavior';

  Map<String, dynamic> toJson() => _$PostmanItemToJson(this);
}

const _postmanItemSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanItem',
  'type': 'object',
  'properties': {
    'id': {
      'type': ['string', 'null'],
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
    'event': {
      'type': ['array', 'null'],
      'items': {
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
      },
    },
    'request': {
      'oneOf': [
        {
          'type': 'object',
          'properties': {
            'url': {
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
            'auth': {
              'oneOf': [
                {'type': 'null'},
                {
                  'type': 'object',
                  'properties': {
                    'type': {
                      'type': 'string',
                      'enum': [
                        'apikey',
                        'awsv4',
                        'basic',
                        'bearer',
                        'digest',
                        'edgegrid',
                        'hawk',
                        'noauth',
                        'oauth1',
                        'oauth2',
                        'ntlm',
                      ],
                    },
                    'noauth': <String, dynamic>{},
                    'apikey': {
                      'type': ['array', 'null'],
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': <String, dynamic>{},
                          'type': {
                            'type': ['string', 'null'],
                          },
                        },
                        'required': ['key'],
                      },
                    },
                    'awsv4': {
                      'type': ['array', 'null'],
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': <String, dynamic>{},
                          'type': {
                            'type': ['string', 'null'],
                          },
                        },
                        'required': ['key'],
                      },
                    },
                    'basic': {
                      'type': ['array', 'null'],
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': <String, dynamic>{},
                          'type': {
                            'type': ['string', 'null'],
                          },
                        },
                        'required': ['key'],
                      },
                    },
                    'bearer': {
                      'type': ['array', 'null'],
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': <String, dynamic>{},
                          'type': {
                            'type': ['string', 'null'],
                          },
                        },
                        'required': ['key'],
                      },
                    },
                    'digest': {
                      'type': ['array', 'null'],
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': <String, dynamic>{},
                          'type': {
                            'type': ['string', 'null'],
                          },
                        },
                        'required': ['key'],
                      },
                    },
                    'edgegrid': {
                      'type': ['array', 'null'],
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': <String, dynamic>{},
                          'type': {
                            'type': ['string', 'null'],
                          },
                        },
                        'required': ['key'],
                      },
                    },
                    'hawk': {
                      'type': ['array', 'null'],
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': <String, dynamic>{},
                          'type': {
                            'type': ['string', 'null'],
                          },
                        },
                        'required': ['key'],
                      },
                    },
                    'ntlm': {
                      'type': ['array', 'null'],
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': <String, dynamic>{},
                          'type': {
                            'type': ['string', 'null'],
                          },
                        },
                        'required': ['key'],
                      },
                    },
                    'oauth1': {
                      'type': ['array', 'null'],
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': <String, dynamic>{},
                          'type': {
                            'type': ['string', 'null'],
                          },
                        },
                        'required': ['key'],
                      },
                    },
                    'oauth2': {
                      'type': ['array', 'null'],
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': <String, dynamic>{},
                          'type': {
                            'type': ['string', 'null'],
                          },
                        },
                        'required': ['key'],
                      },
                    },
                  },
                  'required': ['type'],
                },
              ],
            },
            'proxy': {
              'type': ['object', 'null'],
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
            },
            'certificate': {
              'type': ['object', 'null'],
              'properties': {
                'name': {
                  'type': ['string', 'null'],
                },
                'matches': {
                  'type': ['array', 'null'],
                  'items': {'type': 'string'},
                },
                'key': {
                  'type': ['object', 'null'],
                  'properties': {'src': <String, dynamic>{}},
                },
                'cert': {
                  'type': ['object', 'null'],
                  'properties': {'src': <String, dynamic>{}},
                },
                'passphrase': {
                  'type': ['string', 'null'],
                },
              },
            },
            'method': {
              'anyOf': [
                {
                  'type': 'string',
                  'enum': [
                    'GET',
                    'PUT',
                    'POST',
                    'PATCH',
                    'DELETE',
                    'COPY',
                    'HEAD',
                    'OPTIONS',
                    'LINK',
                    'UNLINK',
                    'PURGE',
                    'LOCK',
                    'UNLOCK',
                    'PROPFIND',
                    'VIEW',
                  ],
                },
                {'type': 'string'},
                {'type': 'null'},
              ],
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
            'header': {
              'anyOf': [
                {
                  'oneOf': [
                    {
                      'type': 'array',
                      'items': {
                        'type': 'object',
                        'properties': {
                          'key': {'type': 'string'},
                          'value': {'type': 'string'},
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
                        'required': ['key', 'value'],
                      },
                    },
                    {'type': 'string'},
                  ],
                },
                {'type': 'null'},
              ],
            },
            'body': {
              'oneOf': [
                {
                  'type': 'object',
                  'properties': {
                    'mode': {
                      'enum': [
                        'raw',
                        'urlencoded',
                        'formdata',
                        'file',
                        'graphql',
                        null,
                      ],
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
                },
                {'type': 'null'},
              ],
            },
          },
        },
        {'type': 'string'},
      ],
    },
    'response': {
      'type': ['array', 'null'],
      'items': {
        'type': 'object',
        'properties': {
          'id': {
            'type': ['string', 'null'],
          },
          'originalRequest': {
            'anyOf': [
              {
                'oneOf': [
                  {
                    'type': 'object',
                    'properties': {
                      'url': {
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
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'value': {
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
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
                      'auth': {
                        'oneOf': [
                          {'type': 'null'},
                          {
                            'type': 'object',
                            'properties': {
                              'type': {
                                'type': 'string',
                                'enum': [
                                  'apikey',
                                  'awsv4',
                                  'basic',
                                  'bearer',
                                  'digest',
                                  'edgegrid',
                                  'hawk',
                                  'noauth',
                                  'oauth1',
                                  'oauth2',
                                  'ntlm',
                                ],
                              },
                              'noauth': <String, dynamic>{},
                              'apikey': {
                                'type': ['array', 'null'],
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': <String, dynamic>{},
                                    'type': {
                                      'type': ['string', 'null'],
                                    },
                                  },
                                  'required': ['key'],
                                },
                              },
                              'awsv4': {
                                'type': ['array', 'null'],
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': <String, dynamic>{},
                                    'type': {
                                      'type': ['string', 'null'],
                                    },
                                  },
                                  'required': ['key'],
                                },
                              },
                              'basic': {
                                'type': ['array', 'null'],
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': <String, dynamic>{},
                                    'type': {
                                      'type': ['string', 'null'],
                                    },
                                  },
                                  'required': ['key'],
                                },
                              },
                              'bearer': {
                                'type': ['array', 'null'],
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': <String, dynamic>{},
                                    'type': {
                                      'type': ['string', 'null'],
                                    },
                                  },
                                  'required': ['key'],
                                },
                              },
                              'digest': {
                                'type': ['array', 'null'],
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': <String, dynamic>{},
                                    'type': {
                                      'type': ['string', 'null'],
                                    },
                                  },
                                  'required': ['key'],
                                },
                              },
                              'edgegrid': {
                                'type': ['array', 'null'],
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': <String, dynamic>{},
                                    'type': {
                                      'type': ['string', 'null'],
                                    },
                                  },
                                  'required': ['key'],
                                },
                              },
                              'hawk': {
                                'type': ['array', 'null'],
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': <String, dynamic>{},
                                    'type': {
                                      'type': ['string', 'null'],
                                    },
                                  },
                                  'required': ['key'],
                                },
                              },
                              'ntlm': {
                                'type': ['array', 'null'],
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': <String, dynamic>{},
                                    'type': {
                                      'type': ['string', 'null'],
                                    },
                                  },
                                  'required': ['key'],
                                },
                              },
                              'oauth1': {
                                'type': ['array', 'null'],
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': <String, dynamic>{},
                                    'type': {
                                      'type': ['string', 'null'],
                                    },
                                  },
                                  'required': ['key'],
                                },
                              },
                              'oauth2': {
                                'type': ['array', 'null'],
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': <String, dynamic>{},
                                    'type': {
                                      'type': ['string', 'null'],
                                    },
                                  },
                                  'required': ['key'],
                                },
                              },
                            },
                            'required': ['type'],
                          },
                        ],
                      },
                      'proxy': {
                        'type': ['object', 'null'],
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
                      },
                      'certificate': {
                        'type': ['object', 'null'],
                        'properties': {
                          'name': {
                            'type': ['string', 'null'],
                          },
                          'matches': {
                            'type': ['array', 'null'],
                            'items': {'type': 'string'},
                          },
                          'key': {
                            'type': ['object', 'null'],
                            'properties': {'src': <String, dynamic>{}},
                          },
                          'cert': {
                            'type': ['object', 'null'],
                            'properties': {'src': <String, dynamic>{}},
                          },
                          'passphrase': {
                            'type': ['string', 'null'],
                          },
                        },
                      },
                      'method': {
                        'anyOf': [
                          {
                            'type': 'string',
                            'enum': [
                              'GET',
                              'PUT',
                              'POST',
                              'PATCH',
                              'DELETE',
                              'COPY',
                              'HEAD',
                              'OPTIONS',
                              'LINK',
                              'UNLINK',
                              'PURGE',
                              'LOCK',
                              'UNLOCK',
                              'PROPFIND',
                              'VIEW',
                            ],
                          },
                          {'type': 'string'},
                          {'type': 'null'},
                        ],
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
                      'header': {
                        'anyOf': [
                          {
                            'oneOf': [
                              {
                                'type': 'array',
                                'items': {
                                  'type': 'object',
                                  'properties': {
                                    'key': {'type': 'string'},
                                    'value': {'type': 'string'},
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
                                  'required': ['key', 'value'],
                                },
                              },
                              {'type': 'string'},
                            ],
                          },
                          {'type': 'null'},
                        ],
                      },
                      'body': {
                        'oneOf': [
                          {
                            'type': 'object',
                            'properties': {
                              'mode': {
                                'enum': [
                                  'raw',
                                  'urlencoded',
                                  'formdata',
                                  'file',
                                  'graphql',
                                  null,
                                ],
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
                          },
                          {'type': 'null'},
                        ],
                      },
                    },
                  },
                  {'type': 'string'},
                ],
              },
              {'type': 'null'},
            ],
          },
          'responseTime': {
            'type': ['null', 'string', 'number'],
          },
          'timings': {
            'type': ['object', 'null'],
          },
          'header': {
            'oneOf': [
              {
                'type': 'array',
                'items': {
                  'oneOf': [
                    {
                      'type': 'object',
                      'properties': {
                        'key': {'type': 'string'},
                        'value': {'type': 'string'},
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
                      'required': ['key', 'value'],
                    },
                    {'type': 'string'},
                  ],
                },
              },
              {
                'type': ['string', 'null'],
              },
            ],
          },
          'cookie': {
            'type': ['array', 'null'],
            'items': {
              'type': 'object',
              'properties': {
                'domain': {'type': 'string'},
                'expires': {
                  'type': ['string', 'null'],
                },
                'maxAge': {
                  'type': ['string', 'null'],
                },
                'hostOnly': {
                  'type': ['boolean', 'null'],
                },
                'httpOnly': {
                  'type': ['boolean', 'null'],
                },
                'name': {
                  'type': ['string', 'null'],
                },
                'path': {'type': 'string'},
                'secure': {
                  'type': ['boolean', 'null'],
                },
                'session': {
                  'type': ['boolean', 'null'],
                },
                'value': {
                  'type': ['string', 'null'],
                },
                'extensions': {
                  'type': ['array', 'null'],
                },
              },
              'required': ['domain', 'path'],
            },
          },
          'body': {
            'type': ['null', 'string'],
          },
          'status': {
            'type': ['string', 'null'],
          },
          'code': {
            'type': ['integer', 'null'],
          },
        },
      },
    },
    'protocolProfileBehavior': {
      'type': ['object', 'null'],
    },
  },
  'required': ['request'],
};

final class PostmanItemValidator extends JsonValidator {
  PostmanItemValidator._();

  static final instance = PostmanItemValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanItemSchema;
}

extension PostmanItemValidation on PostmanItem {
  List<ValidationError>? validate() {
    final result = PostmanItemValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
