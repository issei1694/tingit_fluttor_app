import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'custom_navigation_drawer_l.dart';
import 'post_model.dart'; // Import your post model

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  _RootPageState createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  late Future<List<Post>> futurePosts;

  final String apiUrl = 'https://gatewayapi.eela.tech/api/v1/posts?app=1234560';
  final String token = 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiIzIiwianRpIjoiMTRjYzM5YTVkZDI2ZWUxMTQyMWE5M2JiNzg2MGE5YTEwMDFhMjliMDQ5YzViMzg0OTE4OTVlNGI5MjhiNTAxMzAyNjM0N2QyYTVjNDZlMTgiLCJpYXQiOjE3MTgxOTMwMTMuMDQzNzcyLCJuYmYiOjE3MTgxOTMwMTMuMDQzNzc1LCJleHAiOjE3NDk3MjkwMTMuMDQwNjg4LCJzdWIiOiIxMTUiLCJzY29wZXMiOltdfQ.JyuCOB2GLb3YfYlebhnMNxi92rqmE1s9o8LXeXq9Q_hkLX67m7yuWgFLufIuoLoh1n3SIv9MKlK6hGdlsUmRN3v2U-0o8UpheIaDHvvCGsoHcti5ct7U86gF7KBRuXlL9qWLs-N7dhsmjX_qj6I8hJhDcGoeGBa0vDCX8vILyvjWJTL-aS3cUQ37hMYz2K41FzdRDeB_l4FzeICFcsoGUfLl1BwkYD-jnhsuQ7sCxeR7cC83jZm3aUxT5ZQ8hHvV8vq0tFe60R-ieuKg1UvQJjqxnn2Kh-EkV5rGBEhgXVgnnmkK55U99a5b0dnPwd1ImsrXGHbft4_X81gQl-mnPT7zrgEAum4tNBvEFm1THERKfj2omikF8gi2-xFoQxnXjgxY3CwJS5zSMf0nu2cS7OQ3pclGZojshybfCDotugxlWqgksD5nNr56AruesvRnAsv2QEtC7OvhRLoZBp3F1rx4-Dum0lg5NnjdvyYiFbF-0M1_KVjiAwLAzVjVOO6HXs1NB5ipm3ev72hAAEEuNCW0uVROR-iTBj5Q4yFU6Eu5jCKbVur3BHeXkU-gWQfWkYQu89pIU9yrXkeI3BO5os4zxvG3OObmhf4et7lAqwE-eDgfzlKDkf1IBnOOzg7bpoHI_hBXCvhonlQLJKDQlGIb4DONwBqrwHVQ-RttkKc'; // Truncated for readability

  @override
  void initState() {
    super.initState();
    futurePosts = fetchPosts();
  }

  Future<List<Post>> fetchPosts() async {
    final response = await http.get(
      Uri.parse(apiUrl),
      headers: {
        'Authorization': token,
      },
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);

      if (jsonData.containsKey('data') && jsonData['data'] != null) {
        List<dynamic> postsData = jsonData['data'];
        return postsData.map((data) => Post.fromJson(data)).toList();
      } else {
        throw Exception('Failed to load posts: "data" field is missing or null');
      }
    } else {
      throw Exception('Failed to load posts: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.white,
    ));

    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white30,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                "assets/images/logo.png",
                width: 200,
                height: 200,
              ),
            ),
            const SizedBox(
              width: 20,
              child: Padding(
                padding: EdgeInsets.only(left: 9.0),
                child: Icon(Icons.notifications),
              ),
            ),
          ],
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        actions: [
          Builder(
            builder: (context) => GestureDetector(
              onTap: () {
                Scaffold.of(context).openEndDrawer();
              },
              child: const Padding(
                padding: EdgeInsets.only(right: 16.0),
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/images/play-button.png"),
                ),
              ),
            ),
          ),
        ],
      ),
      drawer: const CustomNavigationDrawerl(),
      endDrawer: const CustomNavigationDrawerl(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<List<Post>>(
          future: futurePosts,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('No posts available'));
            }

            final posts = snapshot.data!;
            return Column(
              children: [
                Row(
                  children: [
                    const SizedBox(width: 10),
                    const CircleAvatar(
                      backgroundImage: AssetImage('assets/images/avatar1.png'),
                    ),
                    const SizedBox(width: 17),
                    SizedBox(
                      width: screenWidth * 0.7,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black45,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.0),
                          ),
                          elevation: 4,
                        ),
                        child: const Text("What's on your mind?"),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: const Text("Create Post"),
                                content: const TextField(
                                  decoration: InputDecoration(
                                    hintText: "Write something...",
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: const Text("Cancel"),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: const Text("Post"),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: posts.length,
                    itemBuilder: (context, index) {
                      return PostWidget(post: posts[index]);
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
class PostWidget extends StatelessWidget {
  final Post post;

  const PostWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(post.userAvatar),
                ),
                const SizedBox(width: 8.0),
                Text(post.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),

            const SizedBox(height: 10.0),
            Text(post.postBody),
            const SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(onPressed: () {}, child: const Text('Like')),
                TextButton(onPressed: () {}, child: const Text('Comment')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
