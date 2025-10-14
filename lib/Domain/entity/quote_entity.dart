

import '../../Data/model/originator.dart';

class QuoteEntity {
  final int id;
  final Originator originator;
  final String languageCode;
  final String content;
  final String url;
  final List<String> tags;

  QuoteEntity({
    required this.id,
    required this.originator,
    required this.languageCode,
    required this.content,
    required this.url,
    required this.tags
  });
}