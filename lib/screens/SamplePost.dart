import 'package:flutter/material.dart';

class SamplePost extends StatefulWidget {
  final ImageProvider profileImage;
  final String username;
  final ImageProvider postImage;
  final String caption;

  const SamplePost({
    super.key,
    required this.profileImage,
    required this.username,
    required this.postImage,
    required this.caption,
  });

  @override
  _SamplePostState createState() => _SamplePostState();
}

class _SamplePostState extends State<SamplePost> {
  bool _isLiked = false;
  int _likeCount = 0; // Add a like count
  int _commentCount = 0; // Add a comment count

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
    });
  }

  void _incrementComment() {
    setState(() {
      _commentCount += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: widget.profileImage,
            ),
            title: Text(widget.username),
            trailing: const Icon(Icons.more_horiz),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Text(
              widget.caption,
              style: const TextStyle(
                fontSize: 14,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onDoubleTap: _toggleLike, // Handle double-tap to like
            child: Center(
              child: SizedBox(
                width: 330,
                height: 300,
                child: Image(
                  image: widget.postImage,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_outline,
                    color: _isLiked ? Colors.red : Colors.grey[800],
                  ),
                  onPressed: _toggleLike,
                ),
                Text("$_likeCount Likes"),
                IconButton(
                  icon: const Icon(Icons.comment),
                  onPressed: () {
                    _incrementComment();
                    // Optionally, open a comment dialog or page
                  },
                ),
                Text("$_commentCount Comments"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
