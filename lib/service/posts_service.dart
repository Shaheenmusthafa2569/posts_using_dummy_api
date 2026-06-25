import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:posts_using_dummy_api/model/post_model.dart';

class Apiservice {
  Future<List<PostModel>> getPosts() async {
    final response = await http.get(Uri.parse("https://dummyjson.com/posts"));

    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);
      List data = decodedData['posts'];
      return data.map((e) => PostModel.fromJson(e)).toList();
    } else {
      throw Exception('failed to load the posts');
    }
  }

  Future<List<PostModel>> searchPosts(String query) async {
    final response = await http.get(
      Uri.parse("https://dummyjson.com/posts/search?q=$query"),
    );
    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);
      List data = decodedData['posts'];

      return data.map((e) => PostModel.fromJson(e)).toList();
    } else {
      throw Exception('failed to search');
    }
  }
}
