import 'package:flutter/material.dart';
import 'package:web_app_photo/model/photo_model.dart';
import '../../widgets/card_photo.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({
    super.key,
    required this.photo,
    required this.favorites
  });

  final PhotoModel photo;
  final List<PhotoModel> favorites;


  @override
  Widget build(BuildContext context) {
    return CardPhoto(
      photos: photo,
      favorites: favorites,
    );
  }
}

