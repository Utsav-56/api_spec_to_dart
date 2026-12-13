/// AdvancedErrorCustomQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "code": {
///             "type": "integer",
///             "description": "HTTP error code to simulate",
///             "title": "Code"
///         }
///     },
///     "type": "object",
///     "required": [
///         "code"
///     ]
/// }
/// ```
library;

import 'exports.dart';
part 'advanced_error_custom_query_parameters.freezed.dart';
part 'advanced_error_custom_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedErrorCustomQueryParameters
    with _$AdvancedErrorCustomQueryParameters {
  const AdvancedErrorCustomQueryParameters({required this.code});

  factory AdvancedErrorCustomQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedErrorCustomQueryParametersFromJson(json);

  /// code
  @JsonKey(name: AdvancedErrorCustomQueryParameters.codeKey_)
  final int code;

  static const String codeKey_ = 'code';

  Map<String, dynamic> toJson() =>
      _$AdvancedErrorCustomQueryParametersToJson(this);
}
