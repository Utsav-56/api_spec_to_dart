/// BasicBasicStringQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "text": {
///             "type": "string",
///             "maxLength": 50,
///             "minLength": 3,
///             "title": "Text"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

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
