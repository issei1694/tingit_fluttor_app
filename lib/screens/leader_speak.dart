// leader_speaker_page.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LeaderSpeakerPage extends StatefulWidget {
  const LeaderSpeakerPage({super.key});

  @override
  _LeaderSpeakerPageState createState() => _LeaderSpeakerPageState();
}

class _LeaderSpeakerPageState extends State<LeaderSpeakerPage> {
  List<dynamic> leaders = [];
  bool isLoading = true;

  // Track whether to show more reactions and comments
  List<bool> showMoreReactions = [];
  List<bool> showMoreComments = [];

  @override
  void initState() {
    super.initState();
    fetchLeaders();
  }

  Future<void> fetchLeaders() async {
    try {
      final response = await http.get(
        Uri.parse('https://gatewayapi.eela.tech/api/v1/leader-speak?app=1234562'),
        headers: {
          'Authorization': 'Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiJ9.eyJhdWQiOiI5IiwianRpIjoiZjY5ZmNjY2Y0MzY3YmMxYzBjNzUxY2ZmNjM2OTI2MzQxNmZkN2RjMDI3M2I1MGY0MGZlMTU5YzE0MzAxNzUzNzA0MDBmNDEzOTg0NTUwMTEiLCJpYXQiOjE3MTQwNDA0NDUuNTE0NjQyLCJuYmYiOjE3MTQwNDA0NDUuNTE0NjQ1LCJleHAiOjE3NDU1NzY0NDUuNTA5MDg4LCJzdWIiOiIyMDQiLCJzY29wZXMiOltdfQ.FuLXdKfwaz99eLmU9k5GGPWNs2Ml4CkmeOU-zEAoqH-dGZE9PYbgIQOi0OegdUXV_H2rOoHT9MJv9Y860FP5Wam2dkhbTbx-K_J_th8I8y7Vk2boDezgde-wxhE3VUD90y7YHu7yLJUMpRlLJqqkSzwy-IP8RpXjPGFbHDzByJTKErvNuyQOfQg7YLmFyL6gTbM6IdNPJmnu6874dmHBKlhbyUAiK8XQ4ut78S1ddy4CvNAXi_X23mON6piBX54KZYEvCLSLediEWGWC0dwACVyVpcgAXTBBqjdg269-XvKreIKmTSshTrCNUAZtK93kK6DF4DRwbCC8O8UoyhkYYay58VM-iE4F5Ll7U_PnIhvD0XK-jRgu0N67Nadb_YV3h7IGGfd8X2C7qOlvoUwUNEqLnKPIesE-CKX3aM4J8Lz7T_eq_PzzJeNRrhzzvQXFQIymTuSWox_3VNShBo6APIrhzyy2bjqU0hBUyKQltthpLm5BAcpfxy_eXifrussf3oLvz_5i1J6QV_qL9dgRooMlxnTTzDjUO2qcj1a-ZUpekTMyN-IdV4LNV2Y-8PMAbFkAWbH6pfQmaEvHckppLBeYv-BRRWYRgLHMhSYgva9NEndSyQmdPtIe-g9OH3jFLEqHXjU1cowWhn9T3OpTAcqPCi6vyNNFyxo9cSJ8gpQ', // Add your token here
        },
      );

      if (response.statusCode == 200) {
        setState(() {
          leaders = json.decode(response.body)['data'];
          isLoading = false;

          // Initialize the visibility state for reactions and comments
          showMoreReactions = List.generate(leaders.length, (_) => false);
          showMoreComments = List.generate(leaders.length, (_) => false);
        });
      } else {
        // Handle error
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
        title: const Text('Leader Speakers'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: leaders.length,
        itemBuilder: (context, index) {
          final leader = leaders[index];
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLeaderImage(leader['leaderImage']),
                  const SizedBox(height: 8.0),
                  _buildLeaderDetails(leader),
                  _buildReactions(leader['reaction'], index),
                  _buildComments(leader['comment'], index),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLeaderImage(String? imageUrl) {
    return imageUrl != null && imageUrl.isNotEmpty
        ? Image.network(
      imageUrl,
      height: 150,
      fit: BoxFit.cover,
    )
        : Container(
      height: 150,
      color: Colors.grey[300],
      child: const Center(child: Text('No Image Available')),
    );
  }

  Widget _buildLeaderDetails(dynamic leader) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          leader['name'] ?? 'Unnamed Leader',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          leader['designation'] ?? 'Unknown Designation',
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
        Text(
          'Created at: ${leader['created_at']}',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildReactions(List<dynamic> reactions, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8.0),
        Text(
          'Reactions: ${reactions.length}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        // Show reactions only if there is more than 1
        if (reactions.length > 1 && !showMoreReactions[index]) ...[
          const Text('Showing 1 reaction...'),
          TextButton(
            onPressed: () {
              setState(() {
                showMoreReactions[index] = true;
              });
            },
            child: const Text('Show more...'),
          ),
        ],
        // Show all reactions if expanded
        if (showMoreReactions[index] || reactions.length <= 1) ...[
          ...reactions.map((reaction) {
            return Row(
              children: [
                Image.network(
                  reaction['reactionImage'] ?? '',
                  width: 24,
                  height: 24,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 24,
                      height: 24,
                      color: Colors.grey,
                      child: const Center(child: Text('X')),
                    );
                  },
                ),
                const SizedBox(width: 4),
                Text('${reaction['userName']} ${reaction['lastName']}'),
              ],
            );
          }),
        ],
      ],
    );
  }

  Widget _buildComments(List<dynamic> comments, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8.0),
        Text(
          'Comments: ${comments.length}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        // Show comments only if there is more than 1
        if (comments.length > 1 && !showMoreComments[index]) ...[
          const Text('Showing 1 comment...'),
          TextButton(
            onPressed: () {
              setState(() {
                showMoreComments[index] = true;
              });
            },
            child: const Text('Show more...'),
          ),
        ],
        // Show all comments if expanded
        if (showMoreComments[index] || comments.length <= 1) ...[
          ...comments.map((comment) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(comment['userAvatar'] ?? ''),
                  radius: 15,
                  onBackgroundImageError: (error, stackTrace) {
                    // Handle error without returning a widget
                  },
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${comment['userName']} ${comment['lastName']}'),
                      Text(comment['commentBody'] ?? ''),
                      Text(
                        'Posted on: ${comment['created_at']}',
                        style: const TextStyle(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ],
      ],
    );
  }
}
