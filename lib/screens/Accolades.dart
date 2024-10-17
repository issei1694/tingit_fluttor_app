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

class Accolades extends StatefulWidget {
  const Accolades({super.key});

  @override
  _AccoladesState createState() => _AccoladesState();
}

class _AccoladesState extends State<Accolades> {
  List<dynamic> accolades = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchAccolades();
  }

  Future<void> fetchAccolades() async {
    try {
      final response = await http.get(
        Uri.parse('https://gatewayapi.eela.tech/api/v1/accolades?app=1234562'),
        headers: {
          'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ',
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          accolades = json.decode(response.body)['data'];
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
        title: const Text("Accolades"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: accolades.map((accolade) {
            return buildChildCard(accolade);
          }).toList(),
        ),
      ),
    );
  }

  Widget buildChildCard(dynamic accolade) {
    bool isFavorited = false; // Local state for favorite toggle

    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User's Info
          ListTile(

            title: Text(
              accolade['user'] != null && accolade['user']['userName'] != null
                  ? accolade['user']['userName']
                  : 'Unknown User',
            ),
            subtitle: ExpandableText(
              accolade['description'] ?? 'No description',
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
                    '${accolade['reactionCount'] ?? 0}', // Update according to your data structure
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
                      return CommentsSection(postId: accolade['id']); // Update with the correct post ID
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

// Custom widget for expandable text with "Show More" functionality
class ExpandableText extends StatefulWidget {
  final String text;
  final int maxLines;

  const ExpandableText(this.text, {super.key, this.maxLines = 1});

  @override
  _ExpandableTextState createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: isExpanded ? null : widget.maxLines,
          overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
        ),
        if (widget.text.length > 100) // Condition to show "Show More" only for longer texts
          TextButton(
            onPressed: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: Text(isExpanded ? 'Show Less' : 'Show More'),
          ),
      ],
    );
  }
}

class CommentsSection extends StatelessWidget {
  final int postId;

  const CommentsSection({super.key, required this.postId});

  Future<List<Comment>> fetchComments() async {
    final response = await http.get(
      Uri.parse('https://gatewayapi.eela.tech/api/v1/accolades?app=1234562'),
      headers: {
        'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ',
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
            );
          },
        );
      },
    );
  }
}
