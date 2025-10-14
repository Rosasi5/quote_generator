
class Originator {
  final int id;
  final String languageCode;
  final String description;
  final int masterId;
  final String name;
  final String url;

  Originator({
    required this.id,
    required this.languageCode,
    required this.description,
    required this.masterId,
    required this.name,
    required this.url
  });

  factory Originator.fromJson(Map<String, dynamic> json) { //convert to a dart object
    return Originator(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      languageCode: json['language_code'] ?? '',
      description: json['description'] ?? '',
      masterId: json['master_id'] is int ? json['master_id'] : int.parse(json['master_id'].toString()),
      name: json['name'] ?? '',
      url: json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() { //convert to a json object
    return {
      'id': id,
      'language_code': languageCode,
      'description': description,
      'master_id': masterId,
      'name': name,
      'url': url
    };
  }
}