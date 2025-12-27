// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Author _$AuthorFromJson(Map<String, dynamic> json) =>
    Author(key: json['key'] as String?, name: json['name'] as String);

Map<String, dynamic> _$AuthorToJson(Author instance) => <String, dynamic>{
  'key': instance.key,
  'name': instance.name,
};

Book _$BookFromJson(Map<String, dynamic> json) => Book(
  key: json['key'] as String,
  title: json['title'] as String,
  editionCount: (json['edition_count'] as num?)?.toInt(),
  coverId: (json['cover_id'] as num?)?.toInt(),
  coverEditionKey: json['cover_edition_key'] as String?,
  authors: (json['authors'] as List<dynamic>?)
      ?.map((e) => Author.fromJson(e as Map<String, dynamic>))
      .toList(),
  firstPublishYear: (json['first_publish_year'] as num?)?.toInt(),
  subject: (json['subject'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$BookToJson(Book instance) => <String, dynamic>{
  'key': instance.key,
  'title': instance.title,
  'edition_count': instance.editionCount,
  'cover_id': instance.coverId,
  'cover_edition_key': instance.coverEditionKey,
  'authors': instance.authors,
  'first_publish_year': instance.firstPublishYear,
  'subject': instance.subject,
};

BooksResponse _$BooksResponseFromJson(Map<String, dynamic> json) =>
    BooksResponse(
      key: json['key'] as String,
      name: json['name'] as String,
      subjectType: json['subject_type'] as String,
      workCount: (json['work_count'] as num).toInt(),
      works: (json['works'] as List<dynamic>)
          .map((e) => Book.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BooksResponseToJson(BooksResponse instance) =>
    <String, dynamic>{
      'key': instance.key,
      'name': instance.name,
      'subject_type': instance.subjectType,
      'work_count': instance.workCount,
      'works': instance.works,
    };
