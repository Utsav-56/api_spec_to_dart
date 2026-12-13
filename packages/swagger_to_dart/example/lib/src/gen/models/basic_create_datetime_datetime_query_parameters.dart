/// BasicCreateDatetimeDatetimeQueryParameters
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
part 'basic_create_datetime_datetime_query_parameters.freezed.dart';
part 'basic_create_datetime_datetime_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicCreateDatetimeDatetimeQueryParameters
    with _$BasicCreateDatetimeDatetimeQueryParameters {
  const BasicCreateDatetimeDatetimeQueryParameters({required this.dt});

  factory BasicCreateDatetimeDatetimeQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicCreateDatetimeDatetimeQueryParametersFromJson(json);

  /// dt
  @JsonKey(name: BasicCreateDatetimeDatetimeQueryParameters.dtKey_)
  final DateTime dt;

  static const String dtKey_ = 'dt';

  Map<String, dynamic> toJson() =>
      _$BasicCreateDatetimeDatetimeQueryParametersToJson(this);
}
