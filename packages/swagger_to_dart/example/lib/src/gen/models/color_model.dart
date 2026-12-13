import 'exports.dart';
part 'color_model.freezed.dart';
part 'color_model.g.dart';

@freezed
@jsonSerializable
class ColorModel with _$ColorModel {
  const ColorModel({required this.color});

  factory ColorModel.fromJson(Map<String, dynamic> json) =>
      _$ColorModelFromJson(json);

  /// color
  @JsonKey(name: ColorModel.colorKey_)
  final Color color;

  static const String colorKey_ = 'color';

  Map<String, dynamic> toJson() => _$ColorModelToJson(this);
}

const _colorModelSchema = <String, dynamic>{
  '\$schema': 'http://json-schema.org/draft-07/schema#',
  '\$id': 'ColorModel',
  'properties': {
    'color': {'type': 'string', 'format': 'color'},
  },
  'type': 'object',
  'required': ['color'],
};

final class ColorModelValidator extends JsonValidator {
  ColorModelValidator._();

  static final instance = ColorModelValidator._();

  @override
  Map<String, dynamic> get rawSchema => _colorModelSchema;
}

extension ColorModelValidation on ColorModel {
  List<ValidationError>? validate() {
    final result = ColorModelValidator.instance.validate(toJson());
    return result.isEmpty ? null : result;
  }
}
