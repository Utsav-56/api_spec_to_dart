/// ModelsResponseMultipleQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "is_user": {
///             "type": "boolean",
///             "description": "Whether to return a user or location",
///             "default": true,
///             "title": "Is User"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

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
