/// ColorModel
///
/// ```json
/// {
///     "properties": {
///         "color": {
///             "type": "string",
///             "format": "color",
///             "title": "Color"
///         }
///     },
///     "type": "object",
///     "required": [
///         "color"
///     ],
///     "title": "ColorModel"
/// }
/// ```
library;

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
