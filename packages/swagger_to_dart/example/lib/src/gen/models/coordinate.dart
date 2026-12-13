/// Coordinate
///
/// ```json
/// {
///     "properties": {
///         "latitude": {
///             "type": "number",
///             "title": "Latitude"
///         },
///         "longitude": {
///             "type": "number",
///             "title": "Longitude"
///         }
///     },
///     "type": "object",
///     "required": [
///         "latitude",
///         "longitude"
///     ],
///     "title": "Coordinate"
/// }
/// ```
library;

import 'exports.dart';
part 'coordinate.freezed.dart';
part 'coordinate.g.dart';

@freezed
@jsonSerializable
class Coordinate with _$Coordinate {
  const Coordinate({required this.latitude, required this.longitude});

  factory Coordinate.fromJson(Map<String, dynamic> json) =>
      _$CoordinateFromJson(json);

  /// latitude
  @JsonKey(name: Coordinate.latitudeKey_)
  final double latitude;

  /// longitude
  @JsonKey(name: Coordinate.longitudeKey_)
  final double longitude;

  static const String latitudeKey_ = 'latitude';

  static const String longitudeKey_ = 'longitude';

  Map<String, dynamic> toJson() => _$CoordinateToJson(this);
}
