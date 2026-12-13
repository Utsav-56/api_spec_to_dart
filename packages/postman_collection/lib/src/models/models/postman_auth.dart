import 'exports.dart';
part 'postman_auth.freezed.dart';
part 'postman_auth.g.dart';

@freezed
@jsonSerializable
class PostmanAuth with _$PostmanAuth {
  const PostmanAuth({
    required this.type,
    this.noauth,
    this.apikey,
    this.awsv4,
    this.basic,
    this.bearer,
    this.digest,
    this.edgegrid,
    this.hawk,
    this.ntlm,
    this.oauth1,
    this.oauth2,
  });

  factory PostmanAuth.fromJson(Map<String, dynamic> json) =>
      _$PostmanAuthFromJson(json);

  /// type
  @JsonKey(name: PostmanAuth.typeKey_)
  final PostmanAuthType type;

  /// noauth
  @JsonKey(name: PostmanAuth.noauthKey_)
  final dynamic noauth;

  /// apikey
  @JsonKey(name: PostmanAuth.apikeyKey_)
  final List<PostmanAuthAttribute>? apikey;

  /// awsv4
  @JsonKey(name: PostmanAuth.awsv4Key_)
  final List<PostmanAuthAttribute>? awsv4;

  /// basic
  @JsonKey(name: PostmanAuth.basicKey_)
  final List<PostmanAuthAttribute>? basic;

  /// bearer
  @JsonKey(name: PostmanAuth.bearerKey_)
  final List<PostmanAuthAttribute>? bearer;

  /// digest
  @JsonKey(name: PostmanAuth.digestKey_)
  final List<PostmanAuthAttribute>? digest;

  /// edgegrid
  @JsonKey(name: PostmanAuth.edgegridKey_)
  final List<PostmanAuthAttribute>? edgegrid;

  /// hawk
  @JsonKey(name: PostmanAuth.hawkKey_)
  final List<PostmanAuthAttribute>? hawk;

  /// ntlm
  @JsonKey(name: PostmanAuth.ntlmKey_)
  final List<PostmanAuthAttribute>? ntlm;

  /// oauth1
  @JsonKey(name: PostmanAuth.oauth1Key_)
  final List<PostmanAuthAttribute>? oauth1;

  /// oauth2
  @JsonKey(name: PostmanAuth.oauth2Key_)
  final List<PostmanAuthAttribute>? oauth2;

  static const String typeKey_ = 'type';

  static const String noauthKey_ = 'noauth';

  static const String apikeyKey_ = 'apikey';

  static const String awsv4Key_ = 'awsv4';

  static const String basicKey_ = 'basic';

  static const String bearerKey_ = 'bearer';

  static const String digestKey_ = 'digest';

  static const String edgegridKey_ = 'edgegrid';

  static const String hawkKey_ = 'hawk';

  static const String ntlmKey_ = 'ntlm';

  static const String oauth1Key_ = 'oauth1';

  static const String oauth2Key_ = 'oauth2';

  Map<String, dynamic> toJson() => _$PostmanAuthToJson(this);
}

const _postmanAuthSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'PostmanAuth',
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
};

final class PostmanAuthValidator extends JsonValidator {
  PostmanAuthValidator._();

  static final instance = PostmanAuthValidator._();

  @override
  Map<String, dynamic> get rawSchema => _postmanAuthSchema;
}

extension PostmanAuthValidation on PostmanAuth {
  List<ValidationError>? validate() {
    final result = PostmanAuthValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
