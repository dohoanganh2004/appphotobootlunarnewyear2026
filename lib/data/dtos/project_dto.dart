class ProjectDto {
  final int id;
  final int userId;
  final String imagePath;
  final String? framePath;
  final String createdAt;

  const ProjectDto({
    required this.id,
    required this.userId,
    required this.imagePath,
    required this.framePath,
    required this.createdAt
});

  factory ProjectDto.fromMap(Map<String,dynamic> map) {
    return ProjectDto(
      id: (map['id'] ?? 0),
      userId: (map['userId']),
      imagePath: (map['imagePath']),
      framePath: (map['framePath']),
      createdAt: (map['createdAt'])
    );
  }

  Map<String,dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'imagePath': imagePath,
      'framePath': framePath,
      'createdAt': createdAt
    };
  }
}