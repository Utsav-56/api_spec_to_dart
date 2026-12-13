/// CoordinateModel
///
/// ```json
/// {
///     "properties": {
///         "coordinate": {
///             "anyOf": [
///                 {
///                     "$ref": "#/components/schemas/Coordinate"
///                 },
///                 {
///                     "type": "array"
///                 },
///                 {
///                     "type": "string"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "title": "Coordinate"
///         },
///         "latitude": {
///             "anyOf": [
///                 {
///                     "type": "number"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "title": "Latitude"
///         },
///         "longitude": {
///             "anyOf": [
///                 {
///                     "type": "number"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "title": "Longitude"
///         }
///     },
///     "type": "object",
///     "title": "CoordinateModel"
/// }
/// ```
library;

import 'exports.dart';
part 'coordinate_model.freezed.dart';
part 'coordinate_model.g.dart';

@freezed
@jsonSerializable
class CoordinateModel with _$CoordinateModel {
  const CoordinateModel({this.coordinate, this.latitude, this.longitude});

  factory CoordinateModel.fromJson(Map<String, dynamic> json) =>
      _$CoordinateModelFromJson(json);

  /// coordinate
  @JsonKey(name: CoordinateModel.coordinateKey_)
  final CoordinateModelCoordinate? coordinate;

  /// latitude
  @JsonKey(name: CoordinateModel.latitudeKey_)
  final double? latitude;

  /// longitude
  @JsonKey(name: CoordinateModel.longitudeKey_)
  final double? longitude;

  static const String coordinateKey_ = 'coordinate';

  static const String latitudeKey_ = 'latitude';

  static const String longitudeKey_ = 'longitude';

  Map<String, dynamic> toJson() => _$CoordinateModelToJson(this);
}
