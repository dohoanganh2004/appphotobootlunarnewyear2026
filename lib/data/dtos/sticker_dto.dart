class StickerDto {
  final int id;
  final int projectId;
  final String stickerPath;
  final double x;
  final double y;
  final double scale;
  final double rotation;

  const StickerDto({
    required this.id,
    required this.projectId,
    required this.stickerPath,
    required this.x,
    required this.y,
    required this.scale,
    required this.rotation,

});

  factory StickerDto.fromJson(Map<String,dynamic> map) {
    return StickerDto(id: (map['id'] ??''),
        projectId: (map['projectId']),
        stickerPath: (map['stickerPath']),
        x: (map['x']),
        y: (map['y']),
        scale: (map['scale']),
        rotation: map['rotation']);
  }


  Map<String,dynamic> toJson() {
    return {
      'id':id,
      'projectId':projectId,
      'stickerPath':stickerPath,
      'x':x,
      'y':y,
      'scale':scale,
      'rotation':rotation
    };
  }
}