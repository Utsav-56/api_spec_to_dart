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

const _coordinateModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'CoordinateModel',
  'properties': {
    'coordinate': {
      'anyOf': [
        {
          'properties': {
            'latitude': {'type': 'number', 'maximum': 90.0, 'minimum': -90.0},
            'longitude': {
              'type': 'number',
              'maximum': 180.0,
              'minimum': -180.0,
            },
          },
          'type': 'object',
          'required': ['latitude', 'longitude'],
        },
        {
          'type': 'array',
          'maxItems': 2,
          'minItems': 2,
          'items': [
            {'type': 'number'},
            {'type': 'number'},
          ],
        },
        {'type': 'string'},
        {'type': 'null'},
      ],
    },
    'latitude': {
      'anyOf': [
        {'type': 'number', 'maximum': 90.0, 'minimum': -90.0},
        {'type': 'null'},
      ],
    },
    'longitude': {
      'anyOf': [
        {'type': 'number', 'maximum': 180.0, 'minimum': -180.0},
        {'type': 'null'},
      ],
    },
  },
  'type': 'object',
};

final class CoordinateModelValidator extends JsonValidator {
  CoordinateModelValidator._();

  static final instance = CoordinateModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _coordinateModelSchema;
}

extension CoordinateModelValidation on CoordinateModel {
  List<ValidationError>? validate() {
    final result = CoordinateModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
