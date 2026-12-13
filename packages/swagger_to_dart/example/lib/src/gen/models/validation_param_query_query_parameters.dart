/// ValidationParamQueryQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "q": {
///             "anyOf": [
///                 {
///                     "type": "string",
///                     "maxLength": 50,
///                     "minLength": 3,
///                     "pattern": "^[a-zA-Z0-9_-]+$"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "description": "Search query string (alphanumeric with hyphens and underscores)",
///             "title": "Q"
///         },
///         "skip": {
///             "type": "integer",
///             "description": "Number of items to skip",
///             "default": 0,
///             "title": "Skip"
///         },
///         "limit": {
///             "type": "integer",
///             "description": "Maximum number of items to return (1-100)",
///             "default": 10,
///             "title": "Limit"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

import 'exports.dart';
part 'validation_param_query_query_parameters.freezed.dart';
part 'validation_param_query_query_parameters.g.dart';

@freezed
@jsonSerializable
class ValidationParamQueryQueryParameters
    with _$ValidationParamQueryQueryParameters {
  const ValidationParamQueryQueryParameters({
    this.q,
    this.skip = 0,
    this.limit = 10,
  });

  factory ValidationParamQueryQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$ValidationParamQueryQueryParametersFromJson(json);

  /// q
  @JsonKey(name: ValidationParamQueryQueryParameters.qKey_)
  final String? q;

  /// skip
  @JsonKey(name: ValidationParamQueryQueryParameters.skipKey_)
  final int skip;

  /// limit
  @JsonKey(name: ValidationParamQueryQueryParameters.limitKey_)
  final int limit;

  static const String qKey_ = 'q';

  static const String skipKey_ = 'skip';

  static const String limitKey_ = 'limit';

  Map<String, dynamic> toJson() =>
      _$ValidationParamQueryQueryParametersToJson(this);
}
