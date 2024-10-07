class Album {
  final int id;
  final String name;
  final List<ImageData> images;

  Album({
    required this.id,
    required this.name,
    required this.images,
  });

  factory Album.fromJson(Map<String, dynamic> json) {
    var imagesJson = json['images'] as List;
    List<ImageData> imagesList = imagesJson.map((i) => ImageData.fromJson(i)).toList();

    return Album(
      id: json['id'] is String ? int.parse(json['id']) : json['id'] ?? 0, // Ensure this is an int
      name: json['name'] ?? 'Unnamed Album', // Default value if null
      images: imagesList,
    );
  }
}
class ImageData {
  final int id;
  final String image;
  final String newImagePath;
  final String sequence;
  final String? title; // Can be null
  final String? subTitle; // Can be null

  ImageData({
    required this.id,
    required this.image,
    required this.newImagePath,
    required this.sequence,
    this.title,
    this.subTitle,
  });

  factory ImageData.fromJson(Map<String, dynamic> json) {
    return ImageData(
      id: json['id'] is String ? int.parse(json['id']) : json['id'] ?? 0, // Ensure this is an int
      image: json['image'] ?? '',
      newImagePath: json['newImagePath'] ?? '',
      sequence: json['sequence'] ?? '',
      title: json['title'], // This can be null
      subTitle: json['subTitle'], // This can be null
    );
  }
}


class Post {
  final int id;
  final String postBody;
  final String userName;
  final String userAvatar;
  final int reactionCount;
  final Album? album;

  Post({
    required this.id,
    required this.postBody,
    required this.userName,
    required this.userAvatar,
    required this.reactionCount,
    this.album,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      postBody: json['postBody'] ?? '', // Handle potential null
      userName: json['userName'] ?? 'Unknown', // Provide a default value
      userAvatar: json['userAvatar'] ?? '', // Handle potential null
      reactionCount: json['reactionCount'] ?? 0, // Handle potential null
      album: json['album'] != null ? Album.fromJson(json['album']) : null,
    );
  }
}