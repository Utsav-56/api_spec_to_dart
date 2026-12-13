import 'exports.dart';
part 'postman_collection.freezed.dart';
part 'postman_collection.g.dart';

@freezed
@jsonSerializable
class PostmanCollection with _$PostmanCollection {
  const PostmanCollection({
    required this.info,
    required this.item,
    this.event,
    this.variable,
    this.auth,
    this.protocolProfileBehavior,
  });

  factory PostmanCollection.fromJson(Map<String, dynamic> json) =>
      _$PostmanCollectionFromJson(json);

  /// info
  @JsonKey(name: PostmanCollection.infoKey_)
  final PostmanInfo info;

  /// item
  @JsonKey(name: PostmanCollection.itemKey_)
  final List<PostmanItems> item;

  /// event
  @JsonKey(name: PostmanCollection.eventKey_)
  final PostmanEventList? event;

  /// variable
  @JsonKey(name: PostmanCollection.variableKey_)
  final PostmanVariableList? variable;

  /// auth
  @JsonKey(name: PostmanCollection.authKey_)
  final PostmanAuth? auth;

  /// protocolProfileBehavior
  @JsonKey(name: PostmanCollection.protocolProfileBehaviorKey_)
  final PostmanProtocolProfileBehavior? protocolProfileBehavior;

  static const String infoKey_ = 'info';

  static const String itemKey_ = 'item';

  static const String eventKey_ = 'event';

  static const String variableKey_ = 'variable';

  static const String authKey_ = 'auth';

  static const String protocolProfileBehaviorKey_ = 'protocolProfileBehavior';

  Map<String, dynamic> toJson() => _$PostmanCollectionToJson(this);
}

const _postmanCollectionSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanCollection',
  'type': 'object',
  'properties': {
    'info': {
      'type': 'object',
      'properties': {
        'name': {'type': 'string'},
        '_postman_id': {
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
        'version': {
          'anyOf': [
            {
              'oneOf': [
                {
                  'type': 'object',
                  'properties': {
                    'major': {'minimum': 0, 'type': 'integer'},
                    'minor': {'minimum': 0, 'type': 'integer'},
                    'patch': {'minimum': 0, 'type': 'integer'},
                    'identifier': {
                      'type': ['string', 'null'],
                      'maxLength': 10,
                    },
                    'meta': <String, dynamic>{},
                  },
                  'required': ['major', 'minor', 'patch'],
                },
                {'type': 'string'},
              ],
            },
            {'type': 'null'},
          ],
        },
        'schema': {'type': 'string'},
      },
      'required': ['name', 'schema'],
    },
    'item': {
      'type': 'array',
      'items': {
        'oneOf': [
          {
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
                                                  'version':
                                                      <String, dynamic>{},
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
                                                  'version':
                                                      <String, dynamic>{},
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
                                                      'items': {
                                                        'type': 'string',
                                                      },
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
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'type': {
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'version':
                                                              <
                                                                String,
                                                                dynamic
                                                              >{},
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
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'type': {
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'version':
                                                              <
                                                                String,
                                                                dynamic
                                                              >{},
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
                                      'properties': {
                                        'src': <String, dynamic>{},
                                      },
                                    },
                                    'cert': {
                                      'type': ['object', 'null'],
                                      'properties': {
                                        'src': <String, dynamic>{},
                                      },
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'type': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'version':
                                                          <String, dynamic>{},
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'type': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'version':
                                                          <String, dynamic>{},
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
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'type': {
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'version':
                                                              <
                                                                String,
                                                                dynamic
                                                              >{},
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
                                                    'type': [
                                                      'array',
                                                      'string',
                                                      'null',
                                                    ],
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
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'type': {
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'version':
                                                              <
                                                                String,
                                                                dynamic
                                                              >{},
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
          },
          {
            'type': 'object',
            'properties': {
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
              'item': {
                'type': 'array',
                'items': {
                  'anyOf': [
                    {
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
                                                        'items': {
                                                          'type': 'string',
                                                        },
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
                                                    'disabled': {
                                                      'type': [
                                                        'boolean',
                                                        'null',
                                                      ],
                                                      'default': false,
                                                    },
                                                    'description': {
                                                      'oneOf': [
                                                        {
                                                          'type': 'object',
                                                          'properties': {
                                                            'content': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'type': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'version':
                                                                <
                                                                  String,
                                                                  dynamic
                                                                >{},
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
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'key': {
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'value':
                                                        <String, dynamic>{},
                                                    'type': {
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                      'enum': [
                                                        'string',
                                                        'boolean',
                                                        'any',
                                                        'number',
                                                        null,
                                                      ],
                                                    },
                                                    'name': {
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'description': {
                                                      'oneOf': [
                                                        {
                                                          'type': 'object',
                                                          'properties': {
                                                            'content': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'type': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'version':
                                                                <
                                                                  String,
                                                                  dynamic
                                                                >{},
                                                          },
                                                        },
                                                        {'type': 'string'},
                                                        {'type': 'null'},
                                                      ],
                                                    },
                                                    'system': {
                                                      'type': [
                                                        'boolean',
                                                        'null',
                                                      ],
                                                      'default': false,
                                                    },
                                                    'disabled': {
                                                      'type': [
                                                        'boolean',
                                                        'null',
                                                      ],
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
                                                      'items': {
                                                        'type': 'string',
                                                      },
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
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'type': {
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'version':
                                                              <
                                                                String,
                                                                dynamic
                                                              >{},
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
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'type': {
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'version':
                                                              <
                                                                String,
                                                                dynamic
                                                              >{},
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
                                      'properties': {
                                        'src': <String, dynamic>{},
                                      },
                                    },
                                    'cert': {
                                      'type': ['object', 'null'],
                                      'properties': {
                                        'src': <String, dynamic>{},
                                      },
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'type': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'version':
                                                          <String, dynamic>{},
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'type': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'version':
                                                          <String, dynamic>{},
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
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'type': {
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'version':
                                                              <
                                                                String,
                                                                dynamic
                                                              >{},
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
                                                    'type': [
                                                      'array',
                                                      'string',
                                                      'null',
                                                    ],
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
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'type': {
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'version':
                                                              <
                                                                String,
                                                                dynamic
                                                              >{},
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'protocol': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'host': {
                                                        'anyOf': [
                                                          {
                                                            'oneOf': [
                                                              {
                                                                'type':
                                                                    'string',
                                                              },
                                                              {
                                                                'type': 'array',
                                                                'items': {
                                                                  'type':
                                                                      'string',
                                                                },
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
                                                              {
                                                                'type':
                                                                    'string',
                                                              },
                                                              {
                                                                'type': 'array',
                                                                'items': {
                                                                  'oneOf': [
                                                                    {
                                                                      'type': 'string',
                                                                    },
                                                                    {
                                                                      'type': 'object',
                                                                      'properties': {
                                                                        'type': {
                                                                          'type':
                                                                              [
                                                                                'string',
                                                                                'null',
                                                                              ],
                                                                        },
                                                                        'value': {
                                                                          'type':
                                                                              [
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'query': {
                                                        'type': [
                                                          'array',
                                                          'null',
                                                        ],
                                                        'items': {
                                                          'type': 'object',
                                                          'properties': {
                                                            'key': {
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
                                                            'disabled': {
                                                              'type': [
                                                                'boolean',
                                                                'null',
                                                              ],
                                                              'default': false,
                                                            },
                                                            'description': {
                                                              'oneOf': [
                                                                {
                                                                  'type':
                                                                      'object',
                                                                  'properties': {
                                                                    'content': {
                                                                      'type': [
                                                                        'string',
                                                                        'null',
                                                                      ],
                                                                    },
                                                                    'type': {
                                                                      'type': [
                                                                        'string',
                                                                        'null',
                                                                      ],
                                                                    },
                                                                    'version':
                                                                        <
                                                                          String,
                                                                          dynamic
                                                                        >{},
                                                                  },
                                                                },
                                                                {
                                                                  'type':
                                                                      'string',
                                                                },
                                                                {
                                                                  'type':
                                                                      'null',
                                                                },
                                                              ],
                                                            },
                                                          },
                                                        },
                                                      },
                                                      'hash': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'variable': {
                                                        'type': [
                                                          'array',
                                                          'null',
                                                        ],
                                                        'items': {
                                                          'type': 'object',
                                                          'properties': {
                                                            'id': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'key': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'value':
                                                                <
                                                                  String,
                                                                  dynamic
                                                                >{},
                                                            'type': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                              'enum': [
                                                                'string',
                                                                'boolean',
                                                                'any',
                                                                'number',
                                                                null,
                                                              ],
                                                            },
                                                            'name': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'description': {
                                                              'oneOf': [
                                                                {
                                                                  'type':
                                                                      'object',
                                                                  'properties': {
                                                                    'content': {
                                                                      'type': [
                                                                        'string',
                                                                        'null',
                                                                      ],
                                                                    },
                                                                    'type': {
                                                                      'type': [
                                                                        'string',
                                                                        'null',
                                                                      ],
                                                                    },
                                                                    'version':
                                                                        <
                                                                          String,
                                                                          dynamic
                                                                        >{},
                                                                  },
                                                                },
                                                                {
                                                                  'type':
                                                                      'string',
                                                                },
                                                                {
                                                                  'type':
                                                                      'null',
                                                                },
                                                              ],
                                                            },
                                                            'system': {
                                                              'type': [
                                                                'boolean',
                                                                'null',
                                                              ],
                                                              'default': false,
                                                            },
                                                            'disabled': {
                                                              'type': [
                                                                'boolean',
                                                                'null',
                                                              ],
                                                              'default': false,
                                                            },
                                                          },
                                                          'anyOf': [
                                                            {
                                                              'required': [
                                                                'id',
                                                              ],
                                                            },
                                                            {
                                                              'required': [
                                                                'key',
                                                              ],
                                                            },
                                                            {
                                                              'required': [
                                                                'id',
                                                                'key',
                                                              ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value':
                                                            <String, dynamic>{},
                                                        'type': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value':
                                                            <String, dynamic>{},
                                                        'type': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value':
                                                            <String, dynamic>{},
                                                        'type': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value':
                                                            <String, dynamic>{},
                                                        'type': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value':
                                                            <String, dynamic>{},
                                                        'type': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value':
                                                            <String, dynamic>{},
                                                        'type': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value':
                                                            <String, dynamic>{},
                                                        'type': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value':
                                                            <String, dynamic>{},
                                                        'type': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value':
                                                            <String, dynamic>{},
                                                        'type': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value':
                                                            <String, dynamic>{},
                                                        'type': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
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
                                                'properties': {
                                                  'src': <String, dynamic>{},
                                                },
                                              },
                                              'cert': {
                                                'type': ['object', 'null'],
                                                'properties': {
                                                  'src': <String, dynamic>{},
                                                },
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
                                                  'version':
                                                      <String, dynamic>{},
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value': {
                                                          'type': 'string',
                                                        },
                                                        'disabled': {
                                                          'type': [
                                                            'boolean',
                                                            'null',
                                                          ],
                                                          'default': false,
                                                        },
                                                        'description': {
                                                          'oneOf': [
                                                            {
                                                              'type': 'object',
                                                              'properties': {
                                                                'content': {
                                                                  'type': [
                                                                    'string',
                                                                    'null',
                                                                  ],
                                                                },
                                                                'type': {
                                                                  'type': [
                                                                    'string',
                                                                    'null',
                                                                  ],
                                                                },
                                                                'version':
                                                                    <
                                                                      String,
                                                                      dynamic
                                                                    >{},
                                                              },
                                                            },
                                                            {'type': 'string'},
                                                            {'type': 'null'},
                                                          ],
                                                        },
                                                      },
                                                      'required': [
                                                        'key',
                                                        'value',
                                                      ],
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
                                                        'key': {
                                                          'type': 'string',
                                                        },
                                                        'value': {
                                                          'type': [
                                                            'string',
                                                            'null',
                                                          ],
                                                        },
                                                        'disabled': {
                                                          'type': [
                                                            'boolean',
                                                            'null',
                                                          ],
                                                          'default': false,
                                                        },
                                                        'description': {
                                                          'oneOf': [
                                                            {
                                                              'type': 'object',
                                                              'properties': {
                                                                'content': {
                                                                  'type': [
                                                                    'string',
                                                                    'null',
                                                                  ],
                                                                },
                                                                'type': {
                                                                  'type': [
                                                                    'string',
                                                                    'null',
                                                                  ],
                                                                },
                                                                'version':
                                                                    <
                                                                      String,
                                                                      dynamic
                                                                    >{},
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
                                                            'key': {
                                                              'type': 'string',
                                                            },
                                                            'value': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'disabled': {
                                                              'type': [
                                                                'boolean',
                                                                'null',
                                                              ],
                                                              'default': false,
                                                            },
                                                            'type': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                              'enum': [
                                                                'text',
                                                                null,
                                                              ],
                                                            },
                                                            'contentType': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'description': {
                                                              'oneOf': [
                                                                {
                                                                  'type':
                                                                      'object',
                                                                  'properties': {
                                                                    'content': {
                                                                      'type': [
                                                                        'string',
                                                                        'null',
                                                                      ],
                                                                    },
                                                                    'type': {
                                                                      'type': [
                                                                        'string',
                                                                        'null',
                                                                      ],
                                                                    },
                                                                    'version':
                                                                        <
                                                                          String,
                                                                          dynamic
                                                                        >{},
                                                                  },
                                                                },
                                                                {
                                                                  'type':
                                                                      'string',
                                                                },
                                                                {
                                                                  'type':
                                                                      'null',
                                                                },
                                                              ],
                                                            },
                                                          },
                                                          'required': ['key'],
                                                        },
                                                        {
                                                          'properties': {
                                                            'key': {
                                                              'type': 'string',
                                                            },
                                                            'src': {
                                                              'type': [
                                                                'array',
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'disabled': {
                                                              'type': [
                                                                'boolean',
                                                                'null',
                                                              ],
                                                              'default': false,
                                                            },
                                                            'type': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                              'enum': [
                                                                'file',
                                                                null,
                                                              ],
                                                            },
                                                            'contentType': {
                                                              'type': [
                                                                'string',
                                                                'null',
                                                              ],
                                                            },
                                                            'description': {
                                                              'oneOf': [
                                                                {
                                                                  'type':
                                                                      'object',
                                                                  'properties': {
                                                                    'content': {
                                                                      'type': [
                                                                        'string',
                                                                        'null',
                                                                      ],
                                                                    },
                                                                    'type': {
                                                                      'type': [
                                                                        'string',
                                                                        'null',
                                                                      ],
                                                                    },
                                                                    'version':
                                                                        <
                                                                          String,
                                                                          dynamic
                                                                        >{},
                                                                  },
                                                                },
                                                                {
                                                                  'type':
                                                                      'string',
                                                                },
                                                                {
                                                                  'type':
                                                                      'null',
                                                                },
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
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
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'type': {
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'version':
                                                        <String, dynamic>{},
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
                    },
                    {'\$ref': '#/definitions/item-group'},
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
                                                  'version':
                                                      <String, dynamic>{},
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
                                                  'version':
                                                      <String, dynamic>{},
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
              'protocolProfileBehavior': {
                'type': ['object', 'null'],
              },
            },
            'required': ['item'],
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
    'protocolProfileBehavior': {
      'type': ['object', 'null'],
    },
  },
  'required': ['info', 'item'],
  'definitions': {
    'item-group': {
      'type': 'object',
      'properties': {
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
        'item': {
          'type': 'array',
          'items': {
            'anyOf': [
              {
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'type': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'version':
                                                          <String, dynamic>{},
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'type': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'version':
                                                          <String, dynamic>{},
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
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'type': {
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'version':
                                                        <String, dynamic>{},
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
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'type': {
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'version':
                                                        <String, dynamic>{},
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
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'type': {
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'version':
                                                        <String, dynamic>{},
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
                                              'type': [
                                                'array',
                                                'string',
                                                'null',
                                              ],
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
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'type': {
                                                      'type': [
                                                        'string',
                                                        'null',
                                                      ],
                                                    },
                                                    'version':
                                                        <String, dynamic>{},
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
                                                          'items': {
                                                            'type': 'string',
                                                          },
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
                                                              {
                                                                'type':
                                                                    'string',
                                                              },
                                                              {
                                                                'type':
                                                                    'object',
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
                                                      'disabled': {
                                                        'type': [
                                                          'boolean',
                                                          'null',
                                                        ],
                                                        'default': false,
                                                      },
                                                      'description': {
                                                        'oneOf': [
                                                          {
                                                            'type': 'object',
                                                            'properties': {
                                                              'content': {
                                                                'type': [
                                                                  'string',
                                                                  'null',
                                                                ],
                                                              },
                                                              'type': {
                                                                'type': [
                                                                  'string',
                                                                  'null',
                                                                ],
                                                              },
                                                              'version':
                                                                  <
                                                                    String,
                                                                    dynamic
                                                                  >{},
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'key': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'value':
                                                          <String, dynamic>{},
                                                      'type': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                        'enum': [
                                                          'string',
                                                          'boolean',
                                                          'any',
                                                          'number',
                                                          null,
                                                        ],
                                                      },
                                                      'name': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'description': {
                                                        'oneOf': [
                                                          {
                                                            'type': 'object',
                                                            'properties': {
                                                              'content': {
                                                                'type': [
                                                                  'string',
                                                                  'null',
                                                                ],
                                                              },
                                                              'type': {
                                                                'type': [
                                                                  'string',
                                                                  'null',
                                                                ],
                                                              },
                                                              'version':
                                                                  <
                                                                    String,
                                                                    dynamic
                                                                  >{},
                                                            },
                                                          },
                                                          {'type': 'string'},
                                                          {'type': 'null'},
                                                        ],
                                                      },
                                                      'system': {
                                                        'type': [
                                                          'boolean',
                                                          'null',
                                                        ],
                                                        'default': false,
                                                      },
                                                      'disabled': {
                                                        'type': [
                                                          'boolean',
                                                          'null',
                                                        ],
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
                                                        'required': [
                                                          'id',
                                                          'key',
                                                        ],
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
                                          'properties': {
                                            'src': <String, dynamic>{},
                                          },
                                        },
                                        'cert': {
                                          'type': ['object', 'null'],
                                          'properties': {
                                            'src': <String, dynamic>{},
                                          },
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
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'type': {
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'version':
                                                              <
                                                                String,
                                                                dynamic
                                                              >{},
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
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'type': {
                                                            'type': [
                                                              'string',
                                                              'null',
                                                            ],
                                                          },
                                                          'version':
                                                              <
                                                                String,
                                                                dynamic
                                                              >{},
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
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'disabled': {
                                                        'type': [
                                                          'boolean',
                                                          'null',
                                                        ],
                                                        'default': false,
                                                      },
                                                      'type': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                        'enum': ['text', null],
                                                      },
                                                      'contentType': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'description': {
                                                        'oneOf': [
                                                          {
                                                            'type': 'object',
                                                            'properties': {
                                                              'content': {
                                                                'type': [
                                                                  'string',
                                                                  'null',
                                                                ],
                                                              },
                                                              'type': {
                                                                'type': [
                                                                  'string',
                                                                  'null',
                                                                ],
                                                              },
                                                              'version':
                                                                  <
                                                                    String,
                                                                    dynamic
                                                                  >{},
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
                                                        'type': [
                                                          'array',
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'disabled': {
                                                        'type': [
                                                          'boolean',
                                                          'null',
                                                        ],
                                                        'default': false,
                                                      },
                                                      'type': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                        'enum': ['file', null],
                                                      },
                                                      'contentType': {
                                                        'type': [
                                                          'string',
                                                          'null',
                                                        ],
                                                      },
                                                      'description': {
                                                        'oneOf': [
                                                          {
                                                            'type': 'object',
                                                            'properties': {
                                                              'content': {
                                                                'type': [
                                                                  'string',
                                                                  'null',
                                                                ],
                                                              },
                                                              'type': {
                                                                'type': [
                                                                  'string',
                                                                  'null',
                                                                ],
                                                              },
                                                              'version':
                                                                  <
                                                                    String,
                                                                    dynamic
                                                                  >{},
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
              },
              {'\$ref': '#/definitions/item-group'},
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
        'protocolProfileBehavior': {
          'type': ['object', 'null'],
        },
      },
      'required': ['item'],
    },
  },
};

final class PostmanCollectionValidator extends JsonValidator {
  PostmanCollectionValidator._();

  static final instance = PostmanCollectionValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanCollectionSchema;
}

extension PostmanCollectionValidation on PostmanCollection {
  List<ValidationError>? validate() {
    final result = PostmanCollectionValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
