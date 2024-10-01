import 'package:flutter/material.dart';

class SamplePost extends StatelessWidget {
  final String profileImage;
  final String username;
  final String postImage;
  final String caption;
  final List<Map<String, String>> comments; // Updated to accept List<Map>
  final Function(String) onCommentAdded;

  const SamplePost({
    required this.profileImage,
    required this.username,
    required this.postImage,
    required this.caption,
    required this.comments,
    required this.onCommentAdded,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage(profileImage),
                ),
                const SizedBox(width: 8.0),
                Text(
                  username,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            Image.asset(postImage), // Use post image asset
            const SizedBox(height: 8.0),
            Text(caption),
            const SizedBox(height: 8.0),
            const Text(
              "Comments:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: comments.length,
              itemBuilder: (context, index) {
                final comment = comments[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    children: [
                      const Icon(Icons.comment, size: 16.0),
                      const SizedBox(width: 4.0),
                      Expanded(
                        child: Text(
                          '${comment['username']}: ${comment['comment']}',
                          style: const TextStyle(color: Colors.black54),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 8.0),
            TextField(
              decoration: const InputDecoration(
                hintText: "Add a comment...",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (value) {
                if (value.isNotEmpty) {
                  onCommentAdded(value); // Call the comment added function
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
