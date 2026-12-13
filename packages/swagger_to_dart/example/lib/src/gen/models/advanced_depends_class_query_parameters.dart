/// AdvancedDependsClassQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "db_name": {
///             "type": "string",
///             "default": "default",
///             "title": "Db Name"
///         }
///     },
///     "type": "object",
///     "required": []
/// }
/// ```
library;

import 'exports.dart';
part 'advanced_depends_class_query_parameters.freezed.dart';
part 'advanced_depends_class_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedDependsClassQueryParameters
    with _$AdvancedDependsClassQueryParameters {
  const AdvancedDependsClassQueryParameters({this.dbName = 'default'});

  factory AdvancedDependsClassQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedDependsClassQueryParametersFromJson(json);

  /// dbName
  @JsonKey(name: AdvancedDependsClassQueryParameters.dbNameKey_)
  final String dbName;

  static const String dbNameKey_ = 'db_name';

  Map<String, dynamic> toJson() =>
      _$AdvancedDependsClassQueryParametersToJson(this);
}
