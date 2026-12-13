/// AdvancedDependsQueryQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "q": {
///             "anyOf": [
///                 {
///                     "type": "string"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "description": "Optional search string",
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
///             "description": "Max items to return",
///             "default": 100,
///             "title": "Limit"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

import 'exports.dart';
part 'advanced_depends_query_query_parameters.freezed.dart';
part 'advanced_depends_query_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedDependsQueryQueryParameters
    with _$AdvancedDependsQueryQueryParameters {
  const AdvancedDependsQueryQueryParameters({
    this.q,
    this.skip = 0,
    this.limit = 100,
  });

  factory AdvancedDependsQueryQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedDependsQueryQueryParametersFromJson(json);

  /// q
  @JsonKey(name: AdvancedDependsQueryQueryParameters.qKey_)
  final String? q;

  /// skip
  @JsonKey(name: AdvancedDependsQueryQueryParameters.skipKey_)
  final int skip;

  /// limit
  @JsonKey(name: AdvancedDependsQueryQueryParameters.limitKey_)
  final int limit;

  static const String qKey_ = 'q';

  static const String skipKey_ = 'skip';

  static const String limitKey_ = 'limit';

  Map<String, dynamic> toJson() =>
      _$AdvancedDependsQueryQueryParametersToJson(this);
}
