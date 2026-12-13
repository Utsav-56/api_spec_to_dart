/// DomainModel
///
/// ```json
/// {
///     "properties": {
///         "domain": {
///             "type": "string",
///             "title": "Domain"
///         }
///     },
///     "type": "object",
///     "required": [
///         "domain"
///     ],
///     "title": "DomainModel"
/// }
/// ```
library;

import 'exports.dart';
part 'domain_model.freezed.dart';
part 'domain_model.g.dart';

@freezed
@jsonSerializable
class DomainModel with _$DomainModel {
  const DomainModel({required this.domain});

  factory DomainModel.fromJson(Map<String, dynamic> json) =>
      _$DomainModelFromJson(json);

  /// domain
  @JsonKey(name: DomainModel.domainKey_)
  final String domain;

  static const String domainKey_ = 'domain';

  Map<String, dynamic> toJson() => _$DomainModelToJson(this);
}
