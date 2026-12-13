/// Location
///
/// ```json
/// {
///     "properties": {
///         "lat": {
///             "type": "number",
///             "description": "Latitude coordinate between -90 and 90 degrees",
///             "title": "Latitude"
///         },
///         "lng": {
///             "type": "number",
///             "description": "Longitude coordinate between -180 and 180 degrees",
///             "title": "Longitude"
///         },
///         "name": {
///             "anyOf": [
///                 {
///                     "type": "string"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "description": "Optional location name",
///             "title": "Name"
///         }
///     },
///     "type": "object",
///     "required": [
///         "lat",
///         "lng"
///     ],
///     "title": "Location"
/// }
/// ```
library;

import 'exports.dart';
part 'location.freezed.dart';
part 'location.g.dart';

@freezed
@jsonSerializable
class Location with _$Location {
  const Location({required this.lat, required this.lng, this.name});

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  /// lat
  @JsonKey(name: Location.latKey_)
  final double lat;

  /// lng
  @JsonKey(name: Location.lngKey_)
  final double lng;

  /// name
  @JsonKey(name: Location.nameKey_)
  final String? name;

  static const String latKey_ = 'lat';

  static const String lngKey_ = 'lng';

  static const String nameKey_ = 'name';

  Map<String, dynamic> toJson() => _$LocationToJson(this);
}
