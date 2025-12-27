import 'package:json_annotation/json_annotation.dart';
import '../utils/constants.dart';

part 'book.g.dart';

// model buat author dari openlibrary api
@JsonSerializable()
class Author {
  final String? key;
  final String name;

  Author({this.key, required this.name});

  factory Author.fromJson(Map<String, dynamic> json) => _$AuthorFromJson(json);
  Map<String, dynamic> toJson() => _$AuthorToJson(this);
}

// model utama buku - mapping dari response openlibrary
@JsonSerializable()
class Book {
  final String key;
  final String title;

  @JsonKey(name: 'edition_count')
  final int? editionCount;

  @JsonKey(name: 'cover_id')
  final int? coverId;

  @JsonKey(name: 'cover_edition_key')
  final String? coverEditionKey;

  final List<Author>? authors;

  @JsonKey(name: 'first_publish_year')
  final int? firstPublishYear;

  final List<String>? subject;

  Book({
    required this.key,
    required this.title,
    this.editionCount,
    this.coverId,
    this.coverEditionKey,
    this.authors,
    this.firstPublishYear,
    this.subject,
  });

  factory Book.fromJson(Map<String, dynamic> json) => _$BookFromJson(json);
  Map<String, dynamic> toJson() => _$BookToJson(this);

  // bikin url cover image, default size M
  String? getCoverUrl({String size = AppConstants.coverSizeMedium}) {
    if (coverId == null) return null;
    return '${AppConstants.coversEndpoint}/$coverId-$size.jpg';
  }

  // gabungin semua nama author jadi satu string
  String getAuthorsString() {
    if (authors == null || authors!.isEmpty) return 'Penulis tidak diketahui';
    return authors!.map((a) => a.name).join(', ');
  }

  // shortcut buat copy dgn beberapa field diganti
  Book copyWith({
    String? key,
    String? title,
    int? editionCount,
    int? coverId,
    String? coverEditionKey,
    List<Author>? authors,
    int? firstPublishYear,
    List<String>? subject,
  }) => Book(
    key: key ?? this.key,
    title: title ?? this.title,
    editionCount: editionCount ?? this.editionCount,
    coverId: coverId ?? this.coverId,
    coverEditionKey: coverEditionKey ?? this.coverEditionKey,
    authors: authors ?? this.authors,
    firstPublishYear: firstPublishYear ?? this.firstPublishYear,
    subject: subject ?? this.subject,
  );
}

// wrapper response dari api /subjects/{subject}
@JsonSerializable()
class BooksResponse {
  final String key;
  final String name;

  @JsonKey(name: 'subject_type')
  final String subjectType;

  @JsonKey(name: 'work_count')
  final int workCount;

  final List<Book> works;

  BooksResponse({
    required this.key,
    required this.name,
    required this.subjectType,
    required this.workCount,
    required this.works,
  });

  factory BooksResponse.fromJson(Map<String, dynamic> json) => _$BooksResponseFromJson(json);
  Map<String, dynamic> toJson() => _$BooksResponseToJson(this);
}
