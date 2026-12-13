// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'postman_description_object_value.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostmanDescriptionObjectValue _$PostmanDescriptionObjectValueFromJson(
  Map<String, dynamic> json,
) => PostmanDescriptionObjectValue(
  content: json['content'] as String?,
  type: json['type'] as String?,
  version: json['version'],
);

Map<String, dynamic> _$PostmanDescriptionObjectValueToJson(
  PostmanDescriptionObjectValue instance,
) => <String, dynamic>{
  'content': ?instance.content,
  'type': ?instance.type,
  'version': ?instance.version,
};
