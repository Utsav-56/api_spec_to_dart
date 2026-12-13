/// CountryModel
///
/// ```json
/// {
///     "properties": {
///         "alpha2": {
///             "anyOf": [
///                 {
///                     "type": "string",
///                     "pattern": "^\\w{2}$"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "title": "Alpha2"
///         },
///         "alpha3": {
///             "anyOf": [
///                 {
///                     "type": "string",
///                     "pattern": "^\\w{3}$"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "title": "Alpha3"
///         },
///         "numeric": {
///             "anyOf": [
///                 {
///                     "type": "string",
///                     "pattern": "^[0-9]{3}$"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "title": "Numeric"
///         },
///         "short_name": {
///             "anyOf": [
///                 {
///                     "type": "string"
///                 },
///                 {
///                     "type": "null"
///                 }
///             ],
///             "title": "Short Name"
///         }
///     },
///     "type": "object",
///     "title": "CountryModel"
/// }
/// ```
library;

import 'exports.dart';
part 'country_model.freezed.dart';
part 'country_model.g.dart';

@freezed
@jsonSerializable
class CountryModel with _$CountryModel {
  const CountryModel({this.alpha2, this.alpha3, this.numeric, this.shortName});

  factory CountryModel.fromJson(Map<String, dynamic> json) =>
      _$CountryModelFromJson(json);

  /// alpha2
  @JsonKey(name: CountryModel.alpha2Key_)
  final String? alpha2;

  /// alpha3
  @JsonKey(name: CountryModel.alpha3Key_)
  final String? alpha3;

  /// numeric
  @JsonKey(name: CountryModel.numericKey_)
  final String? numeric;

  /// shortName
  @JsonKey(name: CountryModel.shortNameKey_)
  final String? shortName;

  static const String alpha2Key_ = 'alpha2';

  static const String alpha3Key_ = 'alpha3';

  static const String numericKey_ = 'numeric';

  static const String shortNameKey_ = 'short_name';

  Map<String, dynamic> toJson() => _$CountryModelToJson(this);
}
