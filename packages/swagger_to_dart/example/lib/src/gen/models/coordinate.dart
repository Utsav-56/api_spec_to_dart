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

const _coordinateSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'Coordinate',
  'properties': {
    'latitude': {'type': 'number', 'maximum': 90.0, 'minimum': -90.0},
    'longitude': {'type': 'number', 'maximum': 180.0, 'minimum': -180.0},
  },
  'type': 'object',
  'required': ['latitude', 'longitude'],
};

final class CoordinateValidator extends JsonValidator {
  CoordinateValidator._();

  static final instance = CoordinateValidator._();

  @override
  Map<String, dynamic> get rawSchema => _coordinateSchema;
}

extension CoordinateValidation on Coordinate {
  List<ValidationError>? validate() {
    final result = CoordinateValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
