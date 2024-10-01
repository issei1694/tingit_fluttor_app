class Post {
  final int id;
  final String userName;
  final String postBody;
  final String userAvatar; // Add this line

  Post({
    required this.id,
    required this.userName,
    required this.postBody,
    required this.userAvatar, // Add this line
  });

  // Update fromJson to include userAvatar
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] ?? 0,
      userName: json['userName'] ?? 'Unknown User',
      postBody: json['postBody'] ?? 'No content available',
      userAvatar: json['userAvatar'] ?? 'https://via.placeholder.com/150', // Placeholder avatar URL
    );
  }
}
