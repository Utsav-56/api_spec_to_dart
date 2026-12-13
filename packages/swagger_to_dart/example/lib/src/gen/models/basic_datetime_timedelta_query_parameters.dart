/// BasicDatetimeTimedeltaQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "td": {
///             "type": "string",
///             "format": "duration",
///             "title": "Td"
///         }
///     },
///     "type": "object",
///     "required": [
///         "td"
///     ]
/// }
/// ```
library;

import 'exports.dart';
part 'basic_datetime_timedelta_query_parameters.freezed.dart';
part 'basic_datetime_timedelta_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicDatetimeTimedeltaQueryParameters
    with _$BasicDatetimeTimedeltaQueryParameters {
  const BasicDatetimeTimedeltaQueryParameters({required this.td});

  factory BasicDatetimeTimedeltaQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicDatetimeTimedeltaQueryParametersFromJson(json);

  /// td
  @JsonKey(name: BasicDatetimeTimedeltaQueryParameters.tdKey_)
  final TimeOfDay td;

  static const String tdKey_ = 'td';

  Map<String, dynamic> toJson() =>
      _$BasicDatetimeTimedeltaQueryParametersToJson(this);
}
