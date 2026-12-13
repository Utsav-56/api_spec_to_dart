/// AdvancedSpecialUuidQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "id": {
///             "type": "string",
///             "format": "uuid",
///             "title": "Id"
///         }
///     },
///     "type": "object",
///     "required": [
///         "id"
///     ]
/// }
/// ```
library;

import 'exports.dart';
part 'advanced_special_uuid_query_parameters.freezed.dart';
part 'advanced_special_uuid_query_parameters.g.dart';

@freezed
@jsonSerializable
class AdvancedSpecialUuidQueryParameters
    with _$AdvancedSpecialUuidQueryParameters {
  const AdvancedSpecialUuidQueryParameters({required this.id});

  factory AdvancedSpecialUuidQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$AdvancedSpecialUuidQueryParametersFromJson(json);

  /// id
  @JsonKey(name: AdvancedSpecialUuidQueryParameters.idKey_)
  final String id;

  static const String idKey_ = 'id';

  Map<String, dynamic> toJson() =>
      _$AdvancedSpecialUuidQueryParametersToJson(this);
}
