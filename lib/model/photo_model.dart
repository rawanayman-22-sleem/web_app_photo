
import 'package:hive/hive.dart';
part 'photo_model.g.dart';

@HiveType(typeId: 0)
class PhotoModel extends HiveObject {

  @HiveField(0) // unique num
  final String id;

  @HiveField(1)
  final String namePhotoAr;

  @HiveField(2)
  final String namePhotoEn;

  @HiveField(3)
  final String urlPhoto;

  PhotoModel({
    required this.id,
    required this.namePhotoAr,
    required this.namePhotoEn,
    required this.urlPhoto,
  });

  factory PhotoModel.fromJson(
      Map<String, dynamic> json, {
        required String id,
      }) {
    return PhotoModel(
      id: id,
      namePhotoAr: json['namePhotoAr'] ?? "",
      namePhotoEn: json['namePhotoEn'] ?? "",
      urlPhoto: json['urlPhoto'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "namePhotoAr": namePhotoAr,
      "namePhotoEn": namePhotoEn,
      "urlPhoto": urlPhoto,
    };
  }

  String getName(String lang) {
    return lang == 'ar'
        ? namePhotoAr
        : namePhotoEn;
  }
}