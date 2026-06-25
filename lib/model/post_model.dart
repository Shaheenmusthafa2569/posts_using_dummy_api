class PostModel {
  int id;
  String title;
  String body;
  List<String> tags;
  Map<String, int> reactions;
  int views;
  int userId;

  PostModel({
    required this.id,
    required this.title,
    required this.body,
    required this.tags,
    required this.reactions,
    required this.views,
    required this.userId,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      tags: List<String>.from(json['tags']),
      reactions: Map<String, int>.from(json['reactions']),
      views: json['views'],
      userId: json['userId'],
    );
  }
}
