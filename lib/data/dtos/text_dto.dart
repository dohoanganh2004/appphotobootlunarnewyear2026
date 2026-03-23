class TextDto {
  final int id;
  final int projectId;
  final String content;
  final double x;
  final double y;
  final double fontSize;
  final String color;
  final double rotation;

  TextDto({
    required this.id,
    required this.projectId,
    required this.content,
    required this.x,
    required this.y,
    required this.fontSize,
    required this.color,
    required this.rotation,
  });

  factory TextDto.fromMap(Map<String, dynamic> map) {
    return TextDto(
      id: map['id'],
      projectId: map['projectId'],
      content: map['content'],
      x: map['x'],
      y: map['y'],
      fontSize: map['fontSize'],
      color: map['color'],
      rotation: map['rotation'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'projectId': projectId,
      'content': content,
      'x': x,
      'y': y,
      'fontSize': fontSize,
      'color': color,
      'rotation': rotation,
    };
  }
}