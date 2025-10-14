import 'package:quote_generator/Data/model/originator.dart';
import 'package:quote_generator/Domain/entity/quote_entity.dart';

class Quote {
  final int id;
  final Originator originator;
  final String languageCode;
  final String content;
  final String url;
  final List<String> tags;

  Quote({
    required this.id,
    required this.originator,
    required this.languageCode,
    required this.content,
    required this.url,
    required this.tags
  });

  factory Quote.fromJson(Map<String, dynamic> json) { //convert to dart object of type quote
    return Quote(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      originator: Originator.fromJson(json['originator']),
      languageCode: json['language_code'] ?? '',
      content: json['content'] ?? '',
      url: json['url'] ?? '',
      tags: (json['tags'] as List<dynamic>).map((e) => e.toString()).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {//convert to json object
    return {
      'id': id,
      'originator': originator.toJson(),
      'language_code': languageCode,
      'content': content,
      'url': url,
      'tags': tags
    };
  }

}


extension QuoteXModel on Quote { //convert to entity object model which is used in the application as a dart object
  QuoteEntity toEntity() {
    return QuoteEntity(
      id: id,
      originator: originator,
      languageCode: languageCode,
      content: content,
      url: url,
      tags: tags
    );

  }
}
