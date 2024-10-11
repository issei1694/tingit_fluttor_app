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
      id: json['id'] is String ? int.parse(json['id']) : json['id'] ?? 0,
      name: json['name'] ?? 'Unnamed Album',
      images: imagesList,
    );
  }
}

class ImageData {
  final int id;
  final String image;
  final String newImagePath;
  final String sequence;
  final String? title;
  final String? subTitle;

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
      id: json['id'] is String ? int.parse(json['id']) : json['id'] ?? 0,
      image: json['image'] ?? '',
      newImagePath: json['newImagePath'] ?? '',
      sequence: json['sequence'] ?? '',
      title: json['title'],
      subTitle: json['subTitle'],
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
  final List<Reaction> reactions; // List of reactions
  final List<Comment> comments; // List of comments

  Post({
    required this.id,
    required this.postBody,
    required this.userName,
    required this.userAvatar,
    required this.reactionCount,
    this.album,
    required this.reactions,
    required this.comments,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    var reactionsJson = json['reactions'] as List? ?? [];
    var commentsJson = json['comments'] as List? ?? [];

    return Post(
      id: json['id'] is String ? int.parse(json['id']) : json['id'] ?? 0,
      postBody: json['postBody'] ?? '',
      userName: json['userName'] ?? '',
      userAvatar: json['userAvatar'] ?? '',
      reactionCount: json['reactionCount'] ?? 0,
      album: json['album'] != null ? Album.fromJson(json['album']) : null,
      reactions: reactionsJson.map((i) => Reaction.fromJson(i)).toList(), // Deserialize reactions
      comments: commentsJson.map((i) => Comment.fromJson(i)).toList(), // Deserialize comments
    );
  }
}

class Comment {
  final int id;
  final String commentBody;
  final int userId;
  final String userName;
  final String userAvatar;

  Comment({
    required this.id,
    required this.commentBody,
    required this.userId,
    required this.userName,
    required this.userAvatar,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'] is String ? int.parse(json['id']) : json['id'] ?? 0,
      commentBody: json['commentBody'] ?? '',
      userId: json['userId'] is String ? int.parse(json['userId']) : json['userId'] ?? 0,
      userName: json['userName'] ?? '',
      userAvatar: json['userAvatar'] ?? '',
    );
  }
}

class Event {
  final int id;
  final String type;
  final String startDate;
  final String endDate;
  final String startTime;
  final String endTime;
  final String eventName;
  final String title;
  final String description;
  final String? eventImage;
  final String? thumbnail;
  final DateTime createdAt;

  Event({
    required this.id,
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.startTime,
    required this.endTime,
    required this.eventName,
    required this.title,
    required this.description,
    this.eventImage,
    this.thumbnail,
    required this.createdAt,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] is String ? int.parse(json['id']) : json['id'] ?? 0,
      type: json['type'] ?? '',
      startDate: json['startDate'] ?? '',
      endDate: json['endDate'] ?? '',
      startTime: json['startTime'] ?? '',
      endTime: json['endTime'] ?? '',
      eventName: json['eventname'] ?? '',
      title: json['title'] ?? '',
      description: json['Description'] ?? '',
      eventImage: json['eventImage'],
      thumbnail: json['thumbNail'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}

class LeaderSpeaker {
  final String id;
  final String name;
  final String designation;
  final String createdAt;
  final String leaderImage;
  final List<Reaction> reactions;
  final List<Comment> comments;

  LeaderSpeaker({
    required this.id,
    required this.name,
    required this.designation,
    required this.createdAt,
    required this.leaderImage,
    required this.reactions,
    required this.comments,
  });

  factory LeaderSpeaker.fromJson(Map<String, dynamic> json) {
    var reactionList = json['reaction'] as List? ?? [];
    var commentList = json['comment'] as List? ?? [];

    return LeaderSpeaker(
      id: json['id'] ?? '',
      name: json['name'] ?? 'Unnamed Leader',
      designation: json['designation'] ?? 'Unknown Designation',
      createdAt: json['created_at'] ?? '',
      leaderImage: json['leaderImage'] ?? '',
      reactions: reactionList.map((e) => Reaction.fromJson(e)).toList(),
      comments: commentList.map((e) => Comment.fromJson(e)).toList(),
    );
  }
}

class Reaction {
  final String id;
  final String userId;
  final String userName;
  final String lastName;
  final String reactionImage;

  Reaction({
    required this.id,
    required this.userId,
    required this.userName,
    required this.lastName,
    required this.reactionImage,
  });

  factory Reaction.fromJson(Map<String, dynamic> json) {
    return Reaction(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      lastName: json['lastName'] ?? '',
      reactionImage: json['reactionImage'] ?? '',
    );
  }
}




class BirthdayAnnouncement {
  final String childName;
  final String dateOfBirth;
  final String image;
  final User user;
  final List<Skill> skills;
  final List<Reaction> reactions;
  final int reactionCount;
  final int commentCount;
  final List<Comment> comments;

  BirthdayAnnouncement({
    required this.childName,
    required this.dateOfBirth,
    required this.image,
    required this.user,
    required this.skills,
    required this.reactions,
    required this.reactionCount,
    required this.commentCount,
    required this.comments,
  });

  factory BirthdayAnnouncement.fromJson(Map<String, dynamic> json) {
    return BirthdayAnnouncement(
      childName: json['childName'],
      dateOfBirth: json['dateOfBirth'],
      image: json['image'],
      user: User.fromJson(json['user']),
      skills: (json['skills'] as List)
          .map((skill) => Skill.fromJson(skill))
          .toList(),
      reactions: (json['reactions'] as List)
          .map((reaction) => Reaction.fromJson(reaction))
          .toList(),
      reactionCount: json['reactionCount'],
      commentCount: json['commentCount'],
      comments: (json['comments'] as List)
          .map((comment) => Comment.fromJson(comment))
          .toList(),
    );
  }
}

class User {
  final String userName;
  final String email;
  final String userAvatar;
  final List<Certificate> certificates;
  final List<Skill> skills;

  User({
    required this.userName,
    required this.email,
    required this.userAvatar,
    required this.certificates,
    required this.skills,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userName: json['userName'],
      email: json['email'],
      userAvatar: json['userAvatar'],
      certificates: (json['certificates'] as List)
          .map((certificate) => Certificate.fromJson(certificate))
          .toList(),
      skills: (json['skills'] as List)
          .map((skill) => Skill.fromJson(skill))
          .toList(),
    );
  }
}

class Skill {
  final String skillName;

  Skill({required this.skillName});

  factory Skill.fromJson(Map<String, dynamic> json) {
    return Skill(
      skillName: json['skillName'],
    );
  }
}


class Certificate {
  final String title;
  final String file;

  Certificate({
    required this.title,
    required this.file,
  });

  factory Certificate.fromJson(Map<String, dynamic> json) {
    return Certificate(
      title: json['title'],
      file: json['file'],
    );
  }
}




class Child {
  final int id;
  final String childName;
  final String title;
  final String dateOfBirth;
  final String childImage;
  final String gender;
  final String image;
  final String thumbNail;
  final int reactionCount;
  final int commentCount;
  final List<Reaction> reactions;
  final List<Comment> comments;
  final User user;

  Child({
    required this.id,
    required this.childName,
    required this.title,
    required this.dateOfBirth,
    required this.childImage,
    required this.gender,
    required this.image,
    required this.thumbNail,
    required this.reactionCount,
    required this.commentCount,
    required this.reactions,
    required this.comments,
    required this.user,
  });

  factory Child.fromJson(Map<String, dynamic> json) {
    return Child(
      id: json['id'],
      childName: json['childName'],
      title: json['title'],
      dateOfBirth: json['dateOfBirth'],
      childImage: json['childImage'],
      gender: json['gender'],
      image: json['Image'],
      thumbNail: json['thumbNail'],
      reactionCount: json['reaction_count'],
      commentCount: json['comment_count'],
      reactions: List<Reaction>.from(json['reaction'].map((x) => Reaction.fromJson(x))),
      comments: List<Comment>.from(json['comment'].map((x) => Comment.fromJson(x))),
      user: User.fromJson(json['user']),
    );
  }
}

class Job {
  final int jobId;
  final String jobTitle;
  final String jobDescription;
  final int jobApplication;
  final String state;

  Job({
    required this.jobId,
    required this.jobTitle,
    required this.jobDescription,
    required this.jobApplication,
    required this.state,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      jobId: json['jobId'],
      jobTitle: json['jobTitle'] ?? 'N/A',
      jobDescription: json['jobDescription'] ?? 'N/A',
      jobApplication: json['jobApplication'] ?? 0,
      state: json['location']?['state']?['state'] ?? 'N/A',
    );
  }
}


class Supervisor {
  final String name;
  final String department;
  final String contact;
  final String email;
  final String profileImageUrl;
  final String role;

  Supervisor({
    required this.name,
    required this.department,
    required this.contact,
    required this.email,
    required this.profileImageUrl,
    required this.role,
  });

  factory Supervisor.fromJson(Map<String, dynamic> json) {
    return Supervisor(
      name: json['name'] ?? '',
      department: json['department'] ?? '---',
      contact: json['contact'] ?? '---',
      email: json['email'] ?? '---',
      profileImageUrl: json['profileImageUrl'] ?? '', // Add your field
      role: json['role'] ?? '---',
    );
  }
}
