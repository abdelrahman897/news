class ArticalDataModel {
  final String title;
  final String? author;
  final String? description;
  final String url;
  final String? urlToImage;
  final String publishedAt;
  final String? content;
  final String? sourceId;
  final String sourceName;

  ArticalDataModel({
    required this.title,
    required this.author,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
    required this.sourceId,
    required this.sourceName,
  });

  factory ArticalDataModel.fromJson(Map<String, dynamic> json) {
    return ArticalDataModel(
      title: json['title']??"no title",
      author: json['author'],
      description: json['description'],
      url: json['url'] ?? "",
      urlToImage: json['urlToImage'],
      publishedAt: json['publishedAt']??"",
      content: json['content'],
      sourceId: json['source'] != null ? json['source']['id'] : null,
      sourceName: json['source'] != null ? (json['source']['name'] ?? "Unknown") : "Unknown",
    );
  }
}
