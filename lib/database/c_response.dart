import 'package:hive/hive.dart';

class ResponseData extends HiveObject {
  final int userId;

  final int id;

  final String title;

  final String body;

  final String link;

  final int commentCount;

  ResponseData({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
    required this.link,
    required this.commentCount,
  });

  factory ResponseData.fromJson(Map<String, dynamic> json) => ResponseData(
    id: json['id'],
    userId: json['userId'],
    title: json['title'],
    body: json['body'],
    link: json['link'],
    commentCount: json['comment_count'],
  );
}
