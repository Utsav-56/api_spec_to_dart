import 'exports.dart';
part 'validation_error2.freezed.dart';
part 'validation_error2.g.dart';

@freezed
@jsonSerializable
class ValidationError2 with _$ValidationError2 {
  const ValidationError2({
    required this.loc,
    required this.msg,
    required this.type,
  });

  factory ValidationError2.fromJson(Map<String, dynamic> json) =>
      _$ValidationError2FromJson(json);

  /// loc
  @JsonKey(name: ValidationError2.locKey_)
  final List<dynamic> loc;

  /// msg
  @JsonKey(name: ValidationError2.msgKey_)
  final String msg;

  /// type
  @JsonKey(name: ValidationError2.typeKey_)
  final String type;

  static const String locKey_ = 'loc';

  static const String msgKey_ = 'msg';

  static const String typeKey_ = 'type';

  Map<String, dynamic> toJson() => _$ValidationError2ToJson(this);
}

const _validationError2Schema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ValidationError2',
  'properties': {
    'loc': {
      'items': {
        'anyOf': [
          {'type': 'string'},
          {'type': 'integer'},
        ],
      },
      'type': 'array',
    },
    'msg': {'type': 'string'},
    'type': {'type': 'string'},
  },
  'type': 'object',
  'required': ['loc', 'msg', 'type'],
};

final class ValidationError2Validator extends JsonValidator {
  ValidationError2Validator._();

  static final instance = ValidationError2Validator._();

  @override
  Map<String, dynamic> get rawSchema => _validationError2Schema;
}

extension ValidationError2Validation on ValidationError2 {
  List<ValidationError>? validate() {
    final result = ValidationError2Validator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
