import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'Accolades.dart';

class AssociateSpotlight extends StatefulWidget {
  const AssociateSpotlight({super.key});

  @override
  _AssociateSpotlightState createState() => _AssociateSpotlightState();
}

class _AssociateSpotlightState extends State<AssociateSpotlight> {
  List<dynamic> find = [];
  bool isLoading = true;
  List<bool> isFavorited = []; // Track favorite state for each item

  @override
  void initState() {
    super.initState();
    fetchFind();
  }

  Future<void> fetchFind() async {
    try {
      final response = await http.get(
        Uri.parse(
            'https://gatewayapi.eela.tech/api/v1/associates-feedback?app=1234562'),
        headers: {
          'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ',
          // Replace with valid token
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body)['data'];
        setState(() {
          find = data;
          isFavorited = List.generate(
              find.length, (index) => false); // Initialize favorite states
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

  // Function to strip HTML tags from a string
  String stripHtmlTags(String htmlString) {
    RegExp exp = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: false);
    return htmlString.replaceAll(exp, '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Associate Spotlight"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: find.length,
        itemBuilder: (context, index) {
          return buildFindCard(find[index], index);
        },
      ),
    );
  }

  Widget buildFindCard(dynamic find, int index) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                find['user']['userAvatar'] ?? 'https://via.placeholder.com/150',
              ),
            ),
            title: Row(
              children: [
                Text(find['user']['userName'] ?? 'Unknown User'),
                const Spacer(),
              ],
            ),
            subtitle: Text(
              find != null && find['designation'] != null && find['designation']['designation'] != null
                  ? find['designation']['designation']
                  : '__',
            ),
          ),

          const Divider(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Contact No: ${find['contactNo'] ?? "__"}",
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 5),
                Text(stripHtmlTags(find['description'] ?? "N/A"), // Strip HTML tags
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(
                  Icons.favorite,
                  color: isFavorited[index] ? Colors.red : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    isFavorited[index] =
                    !isFavorited[index]; // Toggle favorite state for this item
                  });
                },
              ),
              IconButton(
                icon: const Icon(Icons.comment, color: Colors.grey),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return CommentsSection(
                          postId: find['id']); // Update with the correct post ID
                    },
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 10), // Space below the Row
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
      Uri.parse('https://gatewayapi.eela.tech/api/v1/associates-feedback?app=1234562'),
      headers: {
        'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body)['data'] as List;
      return data.map((json) => Comment.fromJson(json)).toList();
    } else {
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
        }

        final comments = snapshot.data ?? [];
        return ListView.builder(
          itemCount: comments.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(comments[index].userName),
              subtitle: Text(comments[index].commentBody),
            );
          },
        );
      },
    );
  }
}

class Comment {
  final String userName;
  final String commentBody;

  Comment({required this.userName, required this.commentBody});

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      userName: json['userName'] ?? 'Unknown',
      commentBody: json['commentBody'] ?? 'No comment',
    );
  }
}
