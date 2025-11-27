import 'dart:io';

class ProfileImageRequest {
  ProfileImageRequest({required this.image});

  File image;

  ProfileImageRequest.fromJson(Map<String, dynamic> json)
      : image = json['image'];

  Map<String, dynamic> toJson() => {'image': image};
}
