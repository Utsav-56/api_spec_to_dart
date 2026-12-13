/// BasicDatetimeDateQueryParameters
///
/// ```json
/// {
///     "properties": {
///         "d": {
///             "type": "string",
///             "format": "date",
///             "title": "D"
///         }
///     },
///     "type": "object",
///     "required": [
///         "d"
///     ]
/// }
/// ```
library;

import 'exports.dart';
part 'basic_datetime_date_query_parameters.freezed.dart';
part 'basic_datetime_date_query_parameters.g.dart';

@freezed
@jsonSerializable
class BasicDatetimeDateQueryParameters with _$BasicDatetimeDateQueryParameters {
  const BasicDatetimeDateQueryParameters({required this.d});

  factory BasicDatetimeDateQueryParameters.fromJson(
    Map<String, dynamic> json,
  ) => _$BasicDatetimeDateQueryParametersFromJson(json);

  /// d
  @JsonKey(name: BasicDatetimeDateQueryParameters.dKey_)
  final DateTime d;

  static const String dKey_ = 'd';

  Map<String, dynamic> toJson() =>
      _$BasicDatetimeDateQueryParametersToJson(this);
}
