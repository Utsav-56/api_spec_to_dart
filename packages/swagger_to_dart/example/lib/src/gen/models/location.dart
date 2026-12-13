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

const _locationSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'Location',
  'properties': {
    'lat': {'type': 'number', 'maximum': 90.0, 'minimum': -90.0},
    'lng': {'type': 'number', 'maximum': 180.0, 'minimum': -180.0},
    'name': {
      'anyOf': [
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
  },
  'type': 'object',
  'required': ['lat', 'lng'],
};

final class LocationValidator extends JsonValidator {
  LocationValidator._();

  static final instance = LocationValidator._();

  @override
  Map<String, dynamic> get rawSchema => _locationSchema;
}

extension LocationValidation on Location {
  List<ValidationError>? validate() {
    final result = LocationValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
