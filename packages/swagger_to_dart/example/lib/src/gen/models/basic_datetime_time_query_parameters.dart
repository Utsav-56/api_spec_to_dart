/// BasicDatetimeTimeQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "t": {
///             "type": "string",
///             "format": "time",
///             "title": "T"
///         }
///     },
///     "type": "object",
///     "required": [
///         "t"
///     ]
/// }
/// ```
library;

import 'exports.dart';
part 'basic_datetime_time_query_parameters.freezed.dart';
part 'basic_datetime_time_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicDatetimeTimeQueryParameters with _$BasicDatetimeTimeQueryParameters {
  const BasicDatetimeTimeQueryParameters({required this.t});

  factory BasicDatetimeTimeQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicDatetimeTimeQueryParametersFromJson(json);

  /// t
  @JsonKey(name: BasicDatetimeTimeQueryParameters.tKey_)
  final TimeOfDay t;

  static const String tKey_ = 't';

  Map<String, dynamic> toJson() =>
      _$BasicDatetimeTimeQueryParametersToJson(this);
}
