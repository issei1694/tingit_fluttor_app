import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// Define a Comment model to parse the comment data
class Comment {
  final String userName;
  final String userAvatar;
  final String commentBody;

  Comment({required this.userName, required this.userAvatar, required this.commentBody});

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      userName: json['userName'] ?? 'Unknown User',
      userAvatar: json['userAvatar'] ?? 'default_avatar_url.png',
      commentBody: json['commentBody'] ?? 'No comment',
    );
  }
}

class  Workannouncement extends StatefulWidget {
  const Workannouncement({super.key});

  @override
  _WorkannouncementState createState() => _WorkannouncementState();
}

class _WorkannouncementState extends State<Workannouncement> {
  List<dynamic> Workannouncement = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchWorkannouncement();
  }

  Future<void> fetchWorkannouncement() async {
    try {
      final response = await http.get(
        Uri.parse('https://gatewayapi.eela.tech/api/v1/user-work-anniversary?app=1234562'),
        headers: {
          'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ',
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          Workannouncement = json.decode(response.body)['data'];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
        print('Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Exception: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Work Announcement"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: Workannouncement.map((Workannouncement) {
            return buildChildCard(Workannouncement);
          }).toList(),
        ),
      ),
    );
  }

  Widget buildChildCard(dynamic Workannouncement) {
    bool isFavorited = false; // Local state for favorite toggle

    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Child's Image and Title Info
          Stack(
            children: [
              Image.network(
                Workannouncement['user']['userAvatar'] ?? 'default_image_url.png',
                fit: BoxFit.cover,
                width: double.infinity,
                height: 250,
              ),
              Positioned(
                bottom: 10,
                left: 10,
                child: Container(
                  color: Colors.black54,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Text(
                    "Happy Work Anniversory ${Workannouncement  ['user'] ['userName'] ?? 'Unknown'} ",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),

          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                Workannouncement['user'] != null && Workannouncement['user']['userAvatar'] != null
                    ? Workannouncement['user']['userAvatar']
                    : 'default_avatar_url.png',
              ),
            ),
            title: Text(
              Workannouncement['user'] != null && Workannouncement['user']['userName'] != null
                  ? Workannouncement['user']['userName']
                  : 'Unknown User',
            ),

          ),

          const SizedBox(height: 10.0),

          // Like and Comment Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.favorite,
                      color: isFavorited ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        isFavorited = !isFavorited; // Toggle favorite state
                      });
                    },
                  ),
                  Text(
                    '${Workannouncement['reactionCount'] ?? 0}', // Update according to your data structure
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.comment, color: Colors.grey),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return CommentsSection(postId: Workannouncement['id']); // Update with the correct post ID
                    },
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CommentsSection extends StatelessWidget {
  final int postId;

  const CommentsSection({super.key, required this.postId});

  Future<List<Comment>> fetchComments() async {
    final response = await http.get(
      Uri.parse('https://gatewayapi.eela.tech/api/v1/user-work-anniversary?app=1234562'),
      headers: {
        'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ', // Add your token here
      },
    );

    if (response.statusCode == 200) {
      print('Response body: ${response.body}');
      final jsonData = json.decode(response.body);

      if (jsonData['data'] != null && jsonData['data'] is List) {
        final post = (jsonData['data'] as List).firstWhere(
              (post) => post['id'] == postId,
          orElse: () => null,
        );

        if (post != null && post['comments'] != null) {
          return (post['comments'] as List)
              .map((data) => Comment.fromJson(data))
              .toList();
        } else {
          throw Exception('No comments found for this post');
        }
      } else {
        throw Exception('Unexpected response format: Missing data key');
      }
    } else {
      print('Error ${response.statusCode}: ${response.body}');
      throw Exception('Failed to load comments');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Comment>>(
      future: fetchComments(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No comments available'));
        }

        final comments = snapshot.data!;
        return ListView.builder(
          itemCount: comments.length,
          itemBuilder: (context, index) {
            final comment = comments[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(comment.userAvatar),
              ),
              title: Text(comment.userName),
              subtitle: Text(comment.commentBody),
              trailing: const Icon(Icons.reply),

            );
          },
        );
      },
    );
  }
}
