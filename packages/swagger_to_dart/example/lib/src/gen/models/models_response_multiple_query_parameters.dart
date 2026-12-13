import 'exports.dart';
part 'models_response_multiple_query_parameters.freezed.dart';
part 'models_response_multiple_query_parameters.g.dart';

@freezed
@jsonSerializable
class ModelsResponseMultipleQueryParameters
    with _$ModelsResponseMultipleQueryParameters {
  const ModelsResponseMultipleQueryParameters({this.isUser = true});

  factory ModelsResponseMultipleQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$ModelsResponseMultipleQueryParametersFromJson(json);

  /// isUser
  @JsonKey(name: ModelsResponseMultipleQueryParameters.isUserKey_)
  final bool isUser;

  static const String isUserKey_ = 'is_user';

  Map<String, dynamic> toJson() =>
      _$ModelsResponseMultipleQueryParametersToJson(this);
}

const _modelsResponseMultipleQueryParametersSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ModelsResponseMultipleQueryParameters',
  'type': 'object',
  'properties': {
    'is_user': {
      'type': ['boolean', 'null'],
      'default': true,
    },
  },
};

final class ModelsResponseMultipleQueryParametersValidator
    extends JsonValidator {
  ModelsResponseMultipleQueryParametersValidator._();

  static final instance = ModelsResponseMultipleQueryParametersValidator._();

  @override
  Map<String, dynamic> get rawSchema =>
      _modelsResponseMultipleQueryParametersSchema;
}

extension ModelsResponseMultipleQueryParametersValidation
    on ModelsResponseMultipleQueryParameters {
  List<ValidationError>? validate() {
    final result = ModelsResponseMultipleQueryParametersValidator.instance
        .validate(toJson());
    return result.isEmpty ? null : result;
  }
}
