class Project {
  final int id;
  final int userId;
  final String imagePath;
  final String? framePath;
  final DateTime createdAt;

  const Project({
    required this.id,
    required this.userId,
    required this.imagePath,
    required this.framePath,
    required this.createdAt,
});
}