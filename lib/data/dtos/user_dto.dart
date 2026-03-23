import 'package:flutter/cupertino.dart';

class UserDto {
  final String id;
  final String userName;

  const UserDto({
    required this.id,
    required this.userName,
});

  factory UserDto.fromJson(Map<String,dynamic> json) {
    return UserDto(id: (json['id'] ?? '').toString(),
        userName: (json['userName'] ?? ''));
  }

  // dung cho sql lite
  factory UserDto.fromMap(Map<String,dynamic> map) {
    return UserDto (
      id:(map['id'] ?? '').toString(),
      userName: (map['user_name'] ?? map['username'] ?? map['userName'] ?? '').toString(),
    );
  }
  Map<String,dynamic> toJson() => {
    'id' : id,
    'userName':userName,
  };
}