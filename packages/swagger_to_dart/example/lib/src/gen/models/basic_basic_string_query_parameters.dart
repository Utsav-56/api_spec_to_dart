import 'exports.dart';
part 'basic_basic_string_query_parameters.freezed.dart';
part 'basic_basic_string_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicBasicStringQueryParameters with _$BasicBasicStringQueryParameters {
  const BasicBasicStringQueryParameters({this.text});

  factory BasicBasicStringQueryParameters.fromJson(Map<String, dynamic> json) =>
      _$BasicBasicStringQueryParametersFromJson(json);

  /// text
  @JsonKey(name: BasicBasicStringQueryParameters.textKey_)
  final String? text;

  static const String textKey_ = 'text';

  Map<String, dynamic> toJson() =>
      _$BasicBasicStringQueryParametersToJson(this);
}

const _basicBasicStringQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'BasicBasicStringQueryParameters',
  'type': 'object',
  'properties': {
    'text': {
      'type': ['string', 'null'],
      'minLength': 3,
      'maxLength': 50,
    },
  },
};

final class BasicBasicStringQueryParametersValidator extends JsonValidator {
  BasicBasicStringQueryParametersValidator._();

  static final instance = BasicBasicStringQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema => _basicBasicStringQueryParametersSchema;
}

extension BasicBasicStringQueryParametersValidation
    on BasicBasicStringQueryParameters {
  List<ValidationError>? validate() {
    final result = BasicBasicStringQueryParametersValidator.instance.validate(
      toJson(),
    );
    return result.isEmpty ? null : result;
  }
}
