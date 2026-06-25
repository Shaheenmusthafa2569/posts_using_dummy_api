import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:posts_using_dummy_api/model/post_model.dart';
import 'package:posts_using_dummy_api/service/posts_service.dart';
import 'package:posts_using_dummy_api/theme/appcolor.dart';

class Myhomescreen extends StatefulWidget {
  const Myhomescreen({super.key});

  @override
  State<Myhomescreen> createState() => _MyhomescreenState();
}

class _MyhomescreenState extends State<Myhomescreen> {
  bool isLoading = true;
  Apiservice api = Apiservice();
  List<PostModel> posts = [];
  TextEditingController searchController = TextEditingController();

  Future<void> fetchPosts() async {
    try {
      posts = await api.getPosts();

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SizedBox(
        width: 150,
        height: 50,
        child: FloatingActionButton(
          hoverColor: AppColors.secondary,
          focusColor: AppColors.secondaryDark.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: AppColors.primaryDark.withOpacity(0.5),
              strokeAlign: BorderSide.strokeAlignCenter,
            ),
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
          elevation: 3,
          backgroundColor: AppColors.surfaceLight,
          splashColor: AppColors.surface,
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: AlertDialog(shape: RoundedRectangleBorder()),
                );
              },
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.edit, color: AppColors.textMuted, size: 19),
              SizedBox(width: 8),
              Text(
                "New Post",
                style: TextStyle(fontSize: 19, color: AppColors.textPrimary),
              ),
            ],
          ),
        ),
      ),

      appBar: AppBar(
        backgroundColor: AppColors.background,
        centerTitle: true,
        title: Text(
          "Post Space",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: AppColors.background,
      body: isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(color: AppColors.secondary),
                  const SizedBox(height: 12),
                  Text(
                    "Loading Posts...",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: searchController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            contentPadding: EdgeInsets.all(8),
                            hintText: "Search here...",
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: BorderSide(color: AppColors.primary),
                            ),
                            hintStyle: TextStyle(
                              color: AppColors.textSecondary,
                            ),
                            suffixIcon: Icon(
                              Icons.search,
                              color: AppColors.textPrimary,
                            ),
                            fillColor: AppColors.surfaceLight,
                            filled: true,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.sort, color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    separatorBuilder: (context, index) {
                      return Divider(
                        endIndent: 0,
                        indent: 0,
                        thickness: 0.5,
                        color: AppColors.divider,
                      );
                    },
                    itemCount: posts.length,
                    itemBuilder: (context, index) {
                      final post = posts[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(5),
                          side: BorderSide(color: AppColors.border),
                        ),
                        color: AppColors.surface,
                        elevation: 5,
                        margin: const EdgeInsets.all(8),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                post.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                  fontSize: 18,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                post.body,
                                // maxLines: 3,
                                // overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),

                              const SizedBox(height: 12),

                              Row(
                                children: [
                                  Icon(
                                    Icons.visibility,
                                    size: 18,
                                    color: AppColors.textSecondary,
                                  ),

                                  const SizedBox(width: 4),

                                  Text(
                                    "${post.views}",
                                    style: const TextStyle(
                                      color: AppColors.textPrimary,
                                    ),
                                  ),

                                  SizedBox(width: 10),

                                  Icon(
                                    Icons.thumb_up,
                                    size: 18,
                                    color: AppColors.primaryDark,
                                  ),
                                  const SizedBox(width: 4),

                                  Text(
                                    post.reactions["likes"].toString(),
                                    style: const TextStyle(
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.thumb_down,
                                    size: 18,
                                    color: AppColors.neonPink,
                                  ),
                                  const SizedBox(width: 4),

                                  Text(
                                    post.reactions["dislikes"].toString(),
                                    style: const TextStyle(
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),

                              Wrap(
                                spacing: 6,
                                children: post.tags.map((e) {
                                  return Chip(
                                    elevation: 2,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(11),
                                    ),
                                    label: Text(
                                      "#$e",
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                    backgroundColor: AppColors.surfaceLight,
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
