import 'exports.dart';
part 'postman_request_object_value.freezed.dart';
part 'postman_request_object_value.g.dart';

@freezed
@jsonSerializable
class PostmanRequestObjectValue with _$PostmanRequestObjectValue {
  const PostmanRequestObjectValue({
    this.url,
    this.auth,
    this.proxy,
    this.certificate,
    this.method,
    this.description,
    this.header,
    this.body,
  });

  factory PostmanRequestObjectValue.fromJson(Map<String, dynamic> json) =>
      _$PostmanRequestObjectValueFromJson(json);

  /// url
  @JsonKey(name: PostmanRequestObjectValue.urlKey_)
  final PostmanUrl? url;

  /// auth
  @JsonKey(name: PostmanRequestObjectValue.authKey_)
  final PostmanAuth? auth;

  /// proxy
  @JsonKey(name: PostmanRequestObjectValue.proxyKey_)
  final PostmanProxyConfig? proxy;

  /// certificate
  @JsonKey(name: PostmanRequestObjectValue.certificateKey_)
  final PostmanCertificate? certificate;

  /// method
  @JsonKey(name: PostmanRequestObjectValue.methodKey_)
  final String? method;

  /// description
  @JsonKey(name: PostmanRequestObjectValue.descriptionKey_)
  final PostmanDescription? description;

  /// header
  @JsonKey(name: PostmanRequestObjectValue.headerKey_)
  final PostmanRequestObjectValueHeader? header;

  /// body
  @JsonKey(name: PostmanRequestObjectValue.bodyKey_)
  final PostmanRequestObjectValueBody? body;

  static const String urlKey_ = 'url';

  static const String authKey_ = 'auth';

  static const String proxyKey_ = 'proxy';

  static const String certificateKey_ = 'certificate';

  static const String methodKey_ = 'method';

  static const String descriptionKey_ = 'description';

  static const String headerKey_ = 'header';

  static const String bodyKey_ = 'body';

  Map<String, dynamic> toJson() => _$PostmanRequestObjectValueToJson(this);
}

const _postmanRequestObjectValueSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanRequestObjectValue',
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
};

final class PostmanRequestObjectValueValidator extends JsonValidator {
  PostmanRequestObjectValueValidator._();

  static final instance = PostmanRequestObjectValueValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanRequestObjectValueSchema;
}

extension PostmanRequestObjectValueValidation on PostmanRequestObjectValue {
  List<ValidationError>? validate() {
    final result = PostmanRequestObjectValueValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
