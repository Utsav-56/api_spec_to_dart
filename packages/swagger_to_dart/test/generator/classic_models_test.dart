import 'package:swagger_to_dart/swagger_to_dart.dart';
import 'package:test/test.dart';

import '../support/fixtures.dart';

Map<String, dynamic> _spec(Map<String, dynamic> schemas) => {
  'openapi': '3.1.0',
  'info': {'title': 'Classic models', 'version': '1.0.0'},
  'paths': <String, dynamic>{},
  'components': {'schemas': schemas},
};

void main() {
  test('regular models generate as classic normal classes', () {
    final result = renderSpec(
      _spec({
        'AuthUser': {
          'type': 'object',
          'required': ['id'],
          'properties': {
            'id': {'type': 'string'},
          },
        },
        'AuthResponse': {
          'type': 'object',
          'required': ['user', 'token'],
          'properties': {
            'user': {r'$ref': '#/components/schemas/AuthUser'},
            'token': {
              'type': ['string', 'null'],
            },
            'redirect': {'type': 'boolean'},
            'url': {'type': 'string'},
          },
        },
      }),
    );

    expect(result.errors, isEmpty);
    final authResponse = result.files['models/auth_response.dart']!;

    expect(
      authResponse,
      contains(
        '@freezed\n@jsonSerializable\nclass AuthResponse with _\$AuthResponse {',
      ),
    );
    expect(authResponse, isNot(contains('abstract class AuthResponse')));
    expect(authResponse, isNot(contains('const AuthResponse._();')));
    expect(authResponse, isNot(contains('const factory AuthResponse(')));
    expect(authResponse, isNot(contains('= _AuthResponse')));

    expect(authResponse, contains('const AuthResponse({'));
    expect(authResponse, contains('required this.user,'));
    expect(authResponse, contains('required this.token,'));
    expect(authResponse, contains('this.redirect,'));
    expect(authResponse, contains('this.url,'));

    expect(
      authResponse,
      contains(
        '/// user\n'
        '  @JsonKey(name: AuthResponse.userKey_)\n'
        '  final AuthUser user;',
      ),
    );
    expect(
      authResponse,
      contains(
        '/// token\n'
        '  @JsonKey(name: AuthResponse.tokenKey_)\n'
        '  final String? token;',
      ),
    );
    expect(
      authResponse,
      contains(
        '/// redirect\n'
        '  @JsonKey(name: AuthResponse.redirectKey_)\n'
        '  final bool? redirect;',
      ),
    );
    expect(
      authResponse,
      contains(
        '/// url\n'
        '  @JsonKey(name: AuthResponse.urlKey_)\n'
        '  final String? url;',
      ),
    );

    expect(
      authResponse,
      contains(
        'factory AuthResponse.fromJson(Map<String, dynamic> json) =>\n'
        '      _\$AuthResponseFromJson(json);',
      ),
    );
    expect(
      authResponse,
      contains('Map<String, dynamic> toJson() => _\$AuthResponseToJson(this);'),
    );
    expect(authResponse, contains("static const String userKey_ = 'user';"));
    expect(authResponse, contains("static const String tokenKey_ = 'token';"));
    expect(
      authResponse,
      contains("static const String redirectKey_ = 'redirect';"),
    );
    expect(authResponse, contains("static const String urlKey_ = 'url';"));
  });

  test('defaults use Dart constructor parameter defaults without @Default', () {
    final result = renderSpec(
      _spec({
        'Kind': {
          'type': 'string',
          'enum': ['home', 'work'],
        },
        'Settings': {
          'type': 'object',
          'properties': {
            'mode': {'type': 'string', 'default': 'fast'},
            'tags': {
              'type': 'array',
              'items': {'type': 'string'},
              'default': ['a', 'b'],
            },
            'limits': {
              'type': 'object',
              'default': {'max': 1},
            },
            'kind': {r'$ref': '#/components/schemas/Kind', 'default': 'home'},
          },
        },
      }),
    );

    expect(result.errors, isEmpty);
    final settings = result.files['models/settings.dart']!;

    expect(settings, isNot(contains('@Default(')));
    expect(settings, contains("this.mode = 'fast',"));
    expect(settings, contains("this.tags = const ['a', 'b'],"));
    expect(settings, contains("this.limits = const {'max': 1},"));
    expect(settings, contains('this.kind = Kind.home,'));
    expect(settings, contains('final String mode;'));
    expect(settings, contains('final List<String> tags;'));
    expect(settings, contains('final Map<String, dynamic> limits;'));
    expect(settings, contains('final Kind kind;'));
  });

  test('empty object model emits parameterless const constructor', () {
    final result = renderSpec(
      _spec({
        'Closed': {'type': 'object', 'additionalProperties': false},
      }),
    );

    expect(result.errors, isEmpty);
    final closed = result.files['models/closed.dart']!;

    expect(closed, contains('class Closed with _\$Closed {'));
    expect(closed, isNot(contains('abstract class Closed')));
    expect(closed, contains('const Closed();'));
    expect(closed, isNot(contains('const Closed({});')));
    expect(
      closed,
      contains('Map<String, dynamic> toJson() => _\$ClosedToJson(this);'),
    );
  });

  test('generic models generate as classic normal classes with toJson', () {
    final result = renderSpec(
      _spec({
        'User': {
          'type': 'object',
          'required': ['id'],
          'properties': {
            'id': {'type': 'integer'},
          },
        },
        'BaseResponse_User_': {
          'title': 'BaseResponse[User]',
          'type': 'object',
          'required': ['data', 'message'],
          'properties': {
            'data': {r'$ref': '#/components/schemas/User'},
            'message': {'type': 'string'},
          },
        },
        'Pair_str_int_': {
          'title': 'Pair[str, int]',
          'type': 'object',
          'required': ['first', 'second'],
          'properties': {
            'first': {'type': 'string'},
            'second': {'type': 'integer'},
          },
        },
      }),
      config: const SwaggerToDart(
        generationSource: GenerationSource.fastAPI,
        model: ModelConfig(supportGenericArguments: true),
      ),
    );

    expect(result.errors, isEmpty);

    final baseResponse = result.files['models/base_response.dart']!;
    expect(baseResponse, contains('@Freezed(genericArgumentFactories: true)'));
    expect(baseResponse, contains('@JsonSerializable('));
    expect(
      baseResponse,
      contains('class BaseResponse<T> with _\$BaseResponse<T> {'),
    );
    expect(baseResponse, isNot(contains('abstract class BaseResponse')));
    expect(baseResponse, isNot(contains('const BaseResponse._();')));
    expect(baseResponse, isNot(contains('const factory BaseResponse(')));
    expect(baseResponse, contains('const BaseResponse({'));
    expect(baseResponse, contains('required this.data'));
    expect(baseResponse, contains('required this.message'));
    expect(baseResponse, contains('final T data;'));
    expect(baseResponse, contains('final String message;'));
    expect(
      baseResponse,
      contains(
        'Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>\n'
        '      _\$BaseResponseToJson<T>(this, toJsonT);',
      ),
    );

    final pair = result.files['models/pair.dart']!;
    expect(pair, contains('class Pair<T, T2> with _\$Pair<T, T2> {'));
    expect(pair, contains('final T first;'));
    expect(pair, contains('final T2 second;'));
    expect(
      pair,
      contains(
        'Map<String, dynamic> toJson(\n'
        '    Object? Function(T value) toJsonT,\n'
        '    Object? Function(T2 value) toJsonT2,\n'
        '  ) => _\$PairToJson<T, T2>(this, toJsonT, toJsonT2);',
      ),
    );
  });

  test('a property named from_json does not collide with factory fromJson', () {
    final result = renderSpec(
      _spec({
        'Payload': {
          'type': 'object',
          'properties': {
            'from_json': {'type': 'string'},
          },
        },
      }),
    );

    expect(result.errors, isEmpty);
    final payload = result.files['models/payload.dart']!;
    expect(payload, contains('this.fromJson2'));
    expect(payload, contains('final String? fromJson2;'));
    expect(
      payload,
      contains("static const String fromJson2Key_ = 'from_json';"),
    );
  });
}
