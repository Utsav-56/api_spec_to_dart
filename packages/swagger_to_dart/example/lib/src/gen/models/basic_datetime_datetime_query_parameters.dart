/// BasicDatetimeDatetimeQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "dt": {
///             "type": "string",
///             "format": "date-time",
///             "title": "Dt"
///         }
///     },
///     "type": "object",
///     "required": [
///         "dt"
///     ]
/// }
/// ```
library;

import 'exports.dart';
part 'basic_datetime_datetime_query_parameters.freezed.dart';
part 'basic_datetime_datetime_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicDatetimeDatetimeQueryParameters
    with _$BasicDatetimeDatetimeQueryParameters {
  const BasicDatetimeDatetimeQueryParameters({required this.dt});

  factory BasicDatetimeDatetimeQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicDatetimeDatetimeQueryParametersFromJson(json);

  /// dt
  @JsonKey(name: BasicDatetimeDatetimeQueryParameters.dtKey_)
  final DateTime dt;

  static const String dtKey_ = 'dt';

  Map<String, dynamic> toJson() =>
      _$BasicDatetimeDatetimeQueryParametersToJson(this);
}
