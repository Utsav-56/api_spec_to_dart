/// ISBNModel
///
/// ```json
/// {
///     "properties": {
///         "isbn": {
///             "type": "string",
///             "title": "Isbn"
///         }
///     },
///     "type": "object",
///     "required": [
///         "isbn"
///     ],
///     "title": "ISBNModel"
/// }
/// ```
library;

import 'exports.dart';
part 'isbn_model.freezed.dart';
part 'isbn_model.g.dart';

@freezed
@jsonSerializable
class IsbnModel with _$IsbnModel {
  const IsbnModel({required this.isbn});

  factory IsbnModel.fromJson(Map<String, dynamic> json) =>
      _$IsbnModelFromJson(json);

  /// isbn
  @JsonKey(name: IsbnModel.isbnKey_)
  final String isbn;

  static const String isbnKey_ = 'isbn';

  Map<String, dynamic> toJson() => _$IsbnModelToJson(this);
}
