//
// class PhotoModel {
//   final String id;
//   final String namePhoto;
//   final String urlPhoto;
//
//   PhotoModel({
//     required this.id,
//     required this.namePhoto,
//     required this.urlPhoto,
//   });
//
//   factory PhotoModel.fromJson(Map<String, dynamic> json, {String? id}) {
//     return PhotoModel(
//       id: json['id'].toString(),
//       namePhoto: json['namePhoto'],
//       urlPhoto: json['urlPhoto'],
//     );
//   }
// }

class PhotoModel {

  final String id;
  final String namePhoto;
  final String urlPhoto;

  PhotoModel({
    required this.id,
    required this.namePhoto,
    required this.urlPhoto,
  });

  factory PhotoModel.fromJson(
      Map<String, dynamic> json, {
        required String id,
      }) {

    return PhotoModel(
      id: id,
      namePhoto: json['namePhoto'] ?? "",
      urlPhoto: json['urlPhoto'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {

    return {
      "id": id,
      "namePhoto": namePhoto,
      "urlPhoto": urlPhoto,
    };
  }
}